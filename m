From: "pingberlin" <pingberlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.gitlab doesn't install with grsecurity enabled
Date: Wed, 07 Dec 2016 14:57:26 +0000
Message-ID: <20959.c265468443@nixpkgs.nixlore.dev>
In-Reply-To: <20959@nixpkgs.nixlore.dev>
References: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959#issuecomment-265468443
X-GitHub-Login: pingberlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the following config now for gitlab:

```
  security.grsecurity.enable = true;

  services.gitlab = {
    enable = true;
    databasePassword = "eXaMpl3";
    initialRootPassword = "UseNixOS!";
    https = true;
    host = "gitlab.example.org";
    port = 443;
    user = "git";
    group = "git";
    smtp = {
      enable = true;
      address = "localhost";
      port = 25;
    };
    secrets = {
      db = "uPgq1gtwwHiatiuE0YHqbGa5lEIXH7fMsvuTNgdzJi8P0Dg12gibTzBQbq5LT7PNzcc3BP9P1snHVnduqtGF43PgrQtU7XL93ts6gqe9CBNhjtaqUwutQUDkygP5NrV6";
      secret = "devzJ0Tz0POiDBlrpWmcsjjrLaltyiAdS8TtgT9YNBOoUcDsfppiY3IXZjMVtKgXrFImIennFGOpPN8IkP8ATXpRgDD5rxVnKuTTwYQaci2NtaV1XxOQGjdIE50VGsR3";
      otp = "e1GATJVuS2sUh7jxiPzZPre4qtzGGaS22FR50Xs1TerRVdgI3CBVUi5XYtQ38W4xFeS4mDqi5cQjExE838iViSzCdcG19XSL6qNsfokQP9JugwiftmhmCadtsnHErBMI";
  };
    extraConfig = {
      gitlab = {
        email_from = "gitlab-no-reply@gitlab.example.org";
        email_display_name = "GitLab Intern";
        email_reply_to = "gitlab-no-reply@gitlab.example.org";
        default_projects_features = { builds = false; };
      };
    };
    # Use separate vulnerable ruby version for gitlab needed by some gems
    packages.gitlab = pkgs.gitlab.override {
      ruby = pkgs.ruby.overrideAttrs (attrs: {
        postFixup = "paxmark m $out/bin/ruby";
      });
    };
  };
```


And I'm getting the following error message when doing "nixos-rebuild switch":

```
building Nix...
building the system configuration...
error: attribute ‘overrideAttrs’ missing, at /etc/nixos/configuration.nix:125:14
(use ‘--show-trace’ to show detailed location information)
```


With the following configuration it seems to work:

```
  security.grsecurity.enable = true;

  services.gitlab = {
    enable = true;
    databasePassword = "eXaMpl3";
    initialRootPassword = "UseNixOS!";
    https = true;
    host = "gitlab.example.org";
    port = 443;
    user = "git";
    group = "git";
    smtp = {
      enable = true;
      address = "localhost";
      port = 25;
    };
    secrets = {
      db = "uPgq1gtwwHiatiuE0YHqbGa5lEIXH7fMsvuTNgdzJi8P0Dg12gibTzBQbq5LT7PNzcc3BP9P1snHVnduqtGF43PgrQtU7XL93ts6gqe9CBNhjtaqUwutQUDkygP5NrV6";
      secret = "devzJ0Tz0POiDBlrpWmcsjjrLaltyiAdS8TtgT9YNBOoUcDsfppiY3IXZjMVtKgXrFImIennFGOpPN8IkP8ATXpRgDD5rxVnKuTTwYQaci2NtaV1XxOQGjdIE50VGsR3";
      otp = "e1GATJVuS2sUh7jxiPzZPre4qtzGGaS22FR50Xs1TerRVdgI3CBVUi5XYtQ38W4xFeS4mDqi5cQjExE838iViSzCdcG19XSL6qNsfokQP9JugwiftmhmCadtsnHErBMI";
  };
    extraConfig = {
      gitlab = {
        email_from = "gitlab-no-reply@gitlab.example.org";
        email_display_name = "GitLab Intern";
        email_reply_to = "gitlab-no-reply@gitlab.example.org";
        default_projects_features = { builds = false; };
      };
    };
    # Use separate vulnerable ruby version for gitlab needed by some gems
    packages.gitlab = pkgs.gitlab.override {
      ruby = pkgs.stdenv.lib.overrideDerivation pkgs.ruby (oldAttrs : {
        postFixup = "paxmark m $out/bin/ruby";
      });
    };
  };
```

I'm still no Nix expert sadly, but hopefully get better soon. More reading will propably tell me the difference between "overrideAttrs" and "overrideDerivation". 

So does my working config do the same thing you wanted it to do?
