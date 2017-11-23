From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Thu, 23 Nov 2017 12:46:17 +0000
Message-ID: <19741.c346609455@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-346609455
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What should I do, if the hashes don't match?
```
trying http://repo1.maven.org/maven2/com/vaadin/external/google/android-json/0.0.20131108.vaadin1/android-json-0.0.20131108.vaadin1.pom
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2786  100  2786    0     0   2786      0  0:00:01 --:--:--  0:00:01 66333
output path ‘/nix/store/ny0fq46nsg56p5519r29cyhrr8f2x321-android-json-0.0.20131108.vaadin1.pom’ has sha512 hash ‘0z2675wz1axx7vnrvkjr981jnjsk004w2yz3mcf4dl1wkjb0qlmizlmmrm1ccgjm69l1j1vk77mx3bwsmsd8c57z4cch0b4yh75w32p’ when ‘1i0cghq7b89b23a61jl1cq78ci9axvhk21c6g15mldn6kvl3vd14jkp0qd196cdvk921m8q5fpjjxmd98w7yc34d0f23k6d7gakamrb’ was expected
cannot build derivation ‘/nix/store/11hkzx63ybb1kzv69r969z57n87xwnvl-android-json-0.0.20131108.vaadin1.drv’: 1 dependencies couldn't be built
```
`default.nix`:
```nix
with import <nixpkgs> { };

let
  repoInfo = import ./repo.nix {
    inherit (javaPackages) fetchMaven;
  };
in

javaPackages.mavenbuild rec {
  name = "spring-rest-api";

  src = ./.;

  mavenDeps = repoInfo;

  quiet = false;
  skipTests = true;

  meta = { };

  m2Path = "/de/tobias-happ/spring-rest-api";
}
```
