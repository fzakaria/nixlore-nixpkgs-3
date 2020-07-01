From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 01 Jul 2020 06:03:43 +0000
Message-ID: <84189.c652210845@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-652210845
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took this for a test drive. Some issues i ran into:
- update to sha256 for nodeHeaders in pkgs/servers/peertube/default.nix
- peertuid uid not defined
- nixos module not in nixos/modules/module-list.nix
- default value for package pkgs.webapps not defined (not sure if this is a pending subgroup, changing it to pkgs.peertube seemed to be fine)
- build fails due to a SCSS error:
```
ERROR in Module build failed (from ./node_modules/sass-loader/dist/cjs.js):

  /deep/ h1 {
 ^
      Expected selector.
   ╷
13 │   /deep/ h1{
   │   ^
   ╵
  stdin 13:3  root stylesheet
      in /build/peertube-v2.1.1/client/src/app/+about/about-peertube/about-peertube-contributors.component.scss (line 13, column 3)
```
