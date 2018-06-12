From: "aeat" <aeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rsparkling - h2o: rWrapper.override 'Couldn't resolve host name'
Date: Tue, 12 Jun 2018 07:19:37 +0000
Message-ID: <41879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41879
X-GitHub-Login: aeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
h2o (and due to dependency rsparkling) is failing
codetools in in the pkgs list

config.nix
{
    allowUnfree = true;
    packageOverrides = super: let self = super.pkgs; in
        {
            rStudioEnv = super.rstudioWrapper.override {
                        packages = with self.rPackages; [
                            codetools
                            rsparkling
                            ];
                    };
        };
}

code for methods in class "H2OConnectionMutableState" was not checked for suspicious field assignments (recommended package 'codetools' not available?)
Warning in download.file(md5_url, destfile = md5_file, mode = "w", cacheOK = FALSE,  :
  URL 'http://s3.amazonaws.com/h2o-release/h2o/rel-wheeler/2/Rjar/h2o.jar.md5': status was 'Couldn't resolve host name'
Error in download.file(md5_url, destfile = md5_file, mode = "w", cacheOK = FALSE,  :
  cannot open URL 'http://s3.amazonaws.com/h2o-release/h2o/rel-wheeler/2/Rjar/h2o.jar.md5'
Error : unable to load R code in package 'h2o'

### Steps to reproduce
nix-env -f "<nixpkgs>" -iA rStudioEnv --show-trace

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132618.0f73fef53a9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.132618.0f73fef53a9, nixpkgs-18.09pre142355.41cdec2e513"`
 - channels(aeug): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41879
