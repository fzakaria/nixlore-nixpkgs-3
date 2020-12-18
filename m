From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Fri, 18 Dec 2020 02:42:02 +0000
Message-ID: <85827.c747831206@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#issuecomment-747831206
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed an update which reworks the Nix API so that it can specify more than one resholve invocation.

<a name="flat_example" /> Here's a (very abbreviated) example of how I was handling a package with one sourceable profile script, and one executable utility script:
```nix
resholve.resholvePackage rec {
  # ...
  scripts = [ "bin/hag.bash" "bin/hag_import_history.bash" ];
  interpreter = "${bashInteractive_5}/bin/bash";
  # ...
}
```
<a name="nested_example" /> Here's how it looks with the API update:
```nix
resholve.resholvePackage rec {
  # ...
  solutions = {
    profile = {
      scripts = [ "bin/hag.bash" ];
      interpreter = "none";
    };
    # profile/cmd are arbitrary names; could be a list
    # but I gather set is preferred for overridability
    cmd = {
      scripts = [ "bin/hag_import_history.bash" ];
      interpreter = "${bashInteractive_5}/bin/bash";
    };
  };
  #...
}
```
