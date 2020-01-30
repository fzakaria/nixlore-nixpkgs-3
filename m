From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pueue
Date: Thu, 30 Jan 2020 01:49:35 +0000
Message-ID: <65723.c580047108@nixpkgs.nixlore.dev>
In-Reply-To: <65723@nixpkgs.nixlore.dev>
References: <65723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65723#issuecomment-580047108
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I just used `pkgs.unstable.rustPlatform` so that I got the `unstable` channel instead of NixOS 19.09. This works!
```
pueue = pkgs.unstable.rustPlatform.buildRustPackage rec {
  pname = "pueue";
  version = "0.1.3";
  src = pkgs.fetchFromGitHub {
    owner = "Nukesor";
    repo = "pueue";
    rev = "0e22b660c90a5ab83613af1166c94ce0b457f044";
    sha256 = "1665jcibq5kpz6prmk26zj9w0rb3zw9rlrzml0vmqys121x55phs";
  };
  cargoSha256 = "1gjamwxvr6hfv4iija16k1f9cw6jmry833p4fhq4gshz2kb6bbmh";
  verifyCargoDeps = true;
  meta = with pkgs.stdenv.lib; {
    description =
      "A command-line task management tool for sequential and parallel execution of long-running tasks.";
    homepage = "https://github.com/Nukesor/pueue";
    license = licenses.mit;
    platforms = platforms.unix;
  };
};
```
