From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio's wrapper breaks loading of .Rprofile and use of R_USER_PROFILE
Date: Thu, 23 Apr 2020 03:04:55 +0000
Message-ID: <85840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85840
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A common mechanism to configure R is to create a `.Rprofile` file in the current directory, globally in `~/.Rprofile` or setting the environment variable `R_USER_PROFILE`.
The current rstudio wrapper makes use of the `R_USER_PROFILE` environment variable to inject additional paths via R's `.libPaths()`.
However, once `R_USER_PROFILE` is defined in the environment, R no longer checks for either of the two `.Rprofile` locations mentioned (as can be read [here](https://cran.r-project.org/web/packages/startup/vignettes/startup-intro.html)).
The fact that the wrapper uses `R_USER_PROFILE` also prevents the user from relying on it to customize the session.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA rstudio`
2. create `~/.Rprofile` containing `cat("Hello from .Rprofile")`.
3. If the file is sourced, the message should be printed in the R console

**Expected behavior**
The file specified by the user in `R_USER_PROFILE` should be read or alternatively, `.Rprofile` files should be read in the above mentioned locations. 

**Additional context**
1. If the user has `R_USER_PROFILE` set in their environment, the wrapper should detect this and concatenate file specified by the user with the content of the `fix_libs.R` file (into a temporary file?) and set `R_USER_PROFILE` to this new location.
2. If the user doesn't have `R_USER_PROFILE` set, the wrapper should replicate R's behaviour and source `.Rprofile` as described [here](https://cran.r-project.org/web/packages/startup/vignettes/startup-intro.html).

**Notify maintainers**
@ehmry @changlinli @ciil

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 19.09.git.4284573 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre217261.a2e06fc3423"`
 - nixpkgs: `/var/nixpkgs-channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85840
