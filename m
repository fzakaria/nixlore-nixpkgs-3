From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix php-config header file paths
Date: Sun, 23 Apr 2017 14:37:25 +0000
Message-ID: <24648.c296447715@nixpkgs.nixlore.dev>
In-Reply-To: <24648@nixpkgs.nixlore.dev>
References: <24648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24648#issuecomment-296447715
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schneefux, so it seems I am still able to run uWSGI+PHP from my PR branch.  I am using nix-shell as follows:

1. I have my `php-config-fix2` branch checked out at `/home/asp/src/nixpkgs`
2. I have a default.nix file containing the following:

~~~
with (import /home/asp/src/nixpkgs {});
let uwsgi = callPackage /home/asp/src/nixpkgs/pkgs/servers/uwsgi {
  plugins = [ "php" ];
};
in stdenv.mkDerivation {
  name = "my-env";
  buildInputs = [ uwsgi ];
}
~~~

3. Then I run `nix-shell --run 'uwsgi --plugin php -s :3030 -M' default.nix` to start uWSGI.
4. I'm then connecting to it using Nginx with `uwsgi_pass` and checking that I can view a `phpinfo();` page.

Can you share the way that you are running uWSGI?  Maybe I have not done this correctly for some configuration ...
