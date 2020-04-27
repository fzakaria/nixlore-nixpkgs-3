From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: limesurvey: file upload fails
Date: Mon, 27 Apr 2020 00:34:51 +0000
Message-ID: <86087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86087
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

An image upload fails with:

>An error occurred uploading your file. This may be caused by incorrect permissions for the application /tmp folder.

**To Reproduce**
Steps to reproduce the behavior:
1. create container with limesurvey
```
[root@nixos:~]# nixos-container create foo --config '
services.limesurvey.enable = true;
services.limesurvey.virtualHost =
{
  hostName = "localhost";
  adminAddr = "webmaster@example.org";
};
networking.firewall.allowedTCPPorts = [ 80 ];
'
```
2. start container with `nixos-container start foo`
3. get container IP with `nixos-container show-ip foo`
5. open admin interface at `http://<IP>/admin` and login with `admin/password`
6. create survey
7. edit survey -> settings -> theme options -> Advanced options -> Upload an image

**Expected behavior**
image upload works

**Screenshots**
![Screenshot from 2020-04-27 02-28-59](https://user-images.githubusercontent.com/91113/80324021-e4663c80-882e-11ea-888a-cc39dcb0e8a3.png)

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1577.74a80c5a9ab (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1577.74a80c5a9ab"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.limesurvey
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86087
