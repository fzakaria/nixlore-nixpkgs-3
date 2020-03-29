From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ltrace does not show function calls to selfmade shared library
Date: Sun, 29 Mar 2020 10:49:25 +0000
Message-ID: <45152.c605617464@nixpkgs.nixlore.dev>
In-Reply-To: <45152@nixpkgs.nixlore.dev>
References: <45152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45152#issuecomment-605617464
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.09pre217526.9b3515eb95d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"home-manager, nixos-20.09pre217537.d96bd3394b7, nixos-hardware, nixpkgs-20.09pre217526.9b3515eb95d"`
 - channels(ente): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
$ nix-shell -p ltrace
$ cat <<EOF > foo.c
> int bar(int a) {
> return a+1;
> }
> EOF
$ cat <<EOF >main.c
> int bar(int);
> int main() {
>     return bar(1);
> }
> EOF
$ gcc -shared -o libfoo.so foo.c
$ gcc -o main main.c -L. -lfoo -Wl,-rpath=$(pwd)
$ ltrace ./main 
bar(1, 0x7fff915f8778, 0x7fff915f8788, 0x7fa39c0cb578)                                                                             = 2
+++ exited (status 2) ++
```
@castilma looks like this is solved, please close the issue
@dtzWill as you can see from the example above, work even in `nix-shell` now.
