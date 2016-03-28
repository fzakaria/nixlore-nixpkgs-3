From: "HittingSmoke" <HittingSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Directories created from fetchFromGitHub are not writable
Date: Mon, 28 Mar 2016 19:31:12 +0000
Message-ID: <14277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14277
X-GitHub-Login: HittingSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux nixweb 3.18.26 #1-NixOS
- System: 15.09.1177.f8a795e (Dingo)
- Nix version: 1.10
- Nixpkgs version: 15.09.1177.f8a795e
## Describe your issue here

I am trying to modify the expression for Nginx at /pkgs/servers/http/nginx/default.nix to copmile with Google's [ngx_pagespeed module](https://developers.google.com/speed/pagespeed/module/build_ngx_pagespeed_from_source#build-instructions).

As you can see in the build instructions in that link, part of the build process is downloading the pagespeed optimization library (psol) and extracting it into the module's source directory. I can not find a way to use a Nix expression to write to a downloaded module directory.
### Expected result

Using the following code in the Nix expression:

```
# Get the ngx_pagespeed module source from GitHub
nps-ext = fetchFromGitHub {
  owner = "pagespeed";
  repo = "ngx_pagespeed";
  rev = "v1.10.33.7-beta";
  sha256 = "0xsvdrhgizn36qgpc7440s8nyjn0yn1w4da8lzcxqz723ji98msy";
};

# Get the psol library from Google
psol = fetchurl {
  url = https://dl.google.com/dl/page-speed/psol/1.10.33.6.tar.gz;
  sha256 = "0j9igiswrg8y9xin6xm37xdgcyhz9h6d7mdr2dp96c0an55r7kgm";
};

preConfigure = ''
  # Extract the psol module to the ngx_pagespeed module directory
  tar -xzvf ${psol} -C ${nps-ext}
'';
```

Nix should extract 1.10.33.6.tar.gz to the directory containing the ngx_pagespeed source that was fetched from Github before configuring and compiling Nginx. Then it should compile Nginx with the pagespeed module.
### Actual result

I've tried using tar to extract directly, I've tried extracting the psol archive and using mv to move it into the pagespeed directory. I've tried it in the preConfigure and postUnpack hooks. I've tried using chmod o+w on the pagespeed source directory. In every instance the package fails with a permission denied error when trying to create a directory inside the pagespeed source directory created by the fetchFromGitHub function. This includes when running nix-env with sudo.
### Steps to reproduce

In a Nix expression, use fetchFromGitHub to get source code from a repository.

Try to write to the directory containing the fetched source code.

Run `nix-env -i package -f /path/to/repo/fork/default.nix`

Here is the Nix expression I'm currently testing this with: http://pastebin.com/zVdx0E9K

The modified lines are 19-29, 97, and 131 being the downloading, the --add-module, and the extracting respectively.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14277
