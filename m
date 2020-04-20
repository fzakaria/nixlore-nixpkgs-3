From: "tviti" <tviti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstan: Building models fills up /run/user/1000, then fails
Date: Mon, 20 Apr 2020 00:49:06 +0000
Message-ID: <85590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85590
X-GitHub-Login: tviti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building a stan model using the rstan interface, the build can fail with
the error message:
```
file32cd79bb2405.cpp:496:1: fatal error: error writing to /run/user/1000/ccycZT3z.s: No space left on device
```
(note that the above error message will be hidden unless you set `verbose =
TRUE` in the rstan call that builds the model, e.g. `rstan::sampling`).

**To Reproduce**

Consistently reproducing this is a little challenging, since the deciding
factors are how much space is allocated to `/run/user/1000`, and also whether or
not it gets filled up (I had to ignore this for a long time because the behavior
seemed almost random at first). The stan model doesn't seem to matter either,
since I've seen this happen sporadically with numerous models, but for
posterity, the following chunk is what I was using just now to debug this:
```r
fixedsal_stan_dso <-
  rstan::stan_model("../../stan/models/archie_fixedsalinity.stan",
                    isystem = "../../stan/models",
                    auto_write = TRUE)

fixedsal_stanfit <- (function(stan_dso, standata) {
  init <- function() {
    phi <- runif(standata$N_M)
    return(list(phi = phi))
  }

  standata$rho_w <- get_fluid_res(c(c_aq, c_sea))

  stanfit <- # Sample the posterior:
    rstan::sampling(
      object = stan_dso, seed = 214908,
      data = standata,
      init = init,
      chains = 4,
      cores = 3,
      iter = 4000,
      warmup = 2000,
      refresh = 100,
      save_warmup = TRUE,
      control = list(max_treedepth = 10, adapt_delta = 0.8),
      verbose = TRUE)

  return(stanfit)
})(fixedsal_stan_dso, standata)
```
(sorry, I know that the above is somewhat meaningless without the associated
stan code, but I'm not 100% comfortable putting that in this ticket just
yet).

The following is the actual error (snipped from the rest of the build log):
```
file32cd79bb2405.cpp:496:1: fatal error: error writing to /run/user/1000/ccycZT3z.s: No space left on device
```
Following a [related issue
ticket](https://github.com/NixOS/nixpkgs/issues/54707), reveals that the problem
is =/run/user/1000= being filled up:
```
$ df -h
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        595M     0  595M   0% /dev
tmpfs           5.9G  304M  5.6G   6% /dev/shm
tmpfs           3.0G  7.8M  2.9G   1% /run
tmpfs           5.9G  360K  5.9G   1% /run/wrappers
/dev/sda5       896G  554G  296G  66% /
tmpfs           5.9G     0  5.9G   0% /sys/fs/cgroup
/dev/sda7       511M  188M  324M  37% /boot
tmpfs           1.2G  1.1G  106M  92% /run/user/1000
```
**Additional context**

Using the workaround presented in the [ticket referenced
above](https://github.com/NixOS/nixpkgs/issues/54707) seems to work here as
well:
```
$ sudo mount -o remount,size=16G /run/user/1000
```
Afterwards, the model builds and runs successfully (I haven't inspected the
output data for reasonableness though).

**Notify maintainers**

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.31, NixOS, 20.09.git.8686922e68d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/home/tviti/.config/nixpkgs/nix-src/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85590
