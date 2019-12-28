From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add locations option to virtualHosts
Date: Sat, 28 Dec 2019 22:09:37 +0000
Message-ID: <76583.c569454909@nixpkgs.nixlore.dev>
In-Reply-To: <76583@nixpkgs.nixlore.dev>
References: <76583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76583#issuecomment-569454909
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fundamentally we are trying to map the httpd config format to JSON-like data structures. I don't remember the syntax well enough but I think it's not completely straight-forward. Which is why the current state of the art is to write the config by hand.

Try and take a look at the syntax and thing how it could be represented in pure nix data.

Alternatively the directories could also be transformed into lists to bypass that specific problem:

```
services.httpd = {
  // A list of directory configs
  virtualHosts.localhost.directories = [
    {
      path = pkgs.someWebApp;
      alias = "/";
      index = "index.html";
      extraConfig = "Require all granted";
    };
  ];
};
