From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add locations option to virtualHosts
Date: Fri, 27 Dec 2019 18:24:15 +0000
Message-ID: <76583.c569321074@nixpkgs.nixlore.dev>
In-Reply-To: <76583@nixpkgs.nixlore.dev>
References: <76583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76583#issuecomment-569321074
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm how familiar are you with `nginx` configuration on NixOS? I'm adding a `locations` option to the `httpd` service, which is pretty much a copy+paste of the `nginx` code. Due to the differences in `httpd` and `nginx` configuration I figure a `locations` option won't be sufficient, and a `directories` option will be required too.

Thanks to your [explanation](https://discourse.nixos.org/t/not-allowed-to-refer-to-a-store-path-error/5226/4?u=aanderse) of `unsafeDiscardStringContext` I'm now trying to decide if a `directories` option is "worth it" or not. I think overall it is, though maybe with some documented caveats.

A simple example of using `directories` safely with no problem:
```
services.httpd = {
  enable = true;
  virtualHosts.localhost = {
    directories."/var/www" = {
      alias = "/";
      index = "index.html";
      extraConfig = "Require all granted";
    };
  };
};
```

An example which might not be so safe:
```
services.httpd = {
  enable = true;
  virtualHosts.localhost = {
    directories."${builtins.unsafeDiscardStringContext pkgs.someWebApp}" = {
      alias = "/";
      index = "index.html";
      extraConfig = "Require all granted";
    };
  };
};
```

Usually web app modules will reference `pkg.someWebApp` elsewhere in the module, so practically speaking this probably isn't an issue.

I appreciate any and all feedback @zimbatm. Thanks!
