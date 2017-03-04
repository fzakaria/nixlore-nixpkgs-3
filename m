From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jekyll: 3.0.1 -> 3.4.1
Date: Sat, 04 Mar 2017 01:24:40 +0000
Message-ID: <23471.c284114462@nixpkgs.nixlore.dev>
In-Reply-To: <23471@nixpkgs.nixlore.dev>
References: <23471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23471#issuecomment-284114462
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I guess, this is broken:
```
$ nix-shell -p jekyll --command "jekyll new test"  
Running bundle install in /private/tmp/test... 
  Bundler: There was an error while trying to write to
  Bundler: `/nix/store/l67429rhvrmr7c4c1msb7s8zjq4fx7ad-gemfile-and-lockfile/.bundle/config`.
  Bundler: It is likely that you need to grant write permissions for that path.
```
