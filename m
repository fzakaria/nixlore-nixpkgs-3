From: "Bios-Marcel" <Bios-Marcel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2019-06-13
Date: Thu, 11 Jul 2019 09:58:47 +0000
Message-ID: <64609.c510419568@nixpkgs.nixlore.dev>
In-Reply-To: <64609@nixpkgs.nixlore.dev>
References: <64609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64609#issuecomment-510419568
X-GitHub-Login: Bios-Marcel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying the requested changes I am getting this:

```
hash mismatch in fixed-output derivation '/nix/store/7lzy5cjv73rf7prk7y112hcym5625lj8-source':
  wanted: sha256:0rh58mynxka119g5g5mmz19ffisvj0y7ivc168kaaxbw3fr4v77g
  got:    sha256:1l2ajzqiw2pg2fn37wc4w7x0bswzig2xs9f0xmxxil57m7waf3wg
```

However, none of those hashsums appears in my file. What am I doing wrong herre?

Here is what I got so far:

```nix
{ stdenv, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "cordless";
  version = "2019-06-13";

  src = fetchFromGitHub {
    owner = "Bios-Marcel";
    repo = pname;
    rev = version;
    sha256 = "ef9c4db21b7c75a5263281ed783c905b47e752f8b596575e0a41cd6e7d450566";
  };

  doCheck = true;

  modSha256 = "08a1dg4d7fjdy8w3sbri3ik8k7c1snpa0rzwinal6inzmdyancys";

  subPackages = [ "." ];

  meta = with stdenv.lib; {
    description = "A third party Discord client";
    longDescription = ''
      Cordless is a third party Discord client that runs on the
      commandline and aims to have a low memory footprint and
      bandwidth consumption.
    '';
    homepage = https://www.github.com/Bios-Marcel/cordless;
    license = licenses.bsd3;
    maintainers = [ maintainers.biosmarcel ];
    platforms = platforms.linux;
  };
}
```
