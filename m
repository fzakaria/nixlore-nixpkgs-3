From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HomeAssistant fails to start if using dependencies
Date: Sat, 29 Feb 2020 10:50:09 +0000
Message-ID: <81222.c592932084@nixpkgs.nixlore.dev>
In-Reply-To: <81222@nixpkgs.nixlore.dev>
References: <81222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81222#issuecomment-592932084
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, all components should be listed there — but the purpose of that file is to specify which python libraries the components require, so you'll need to add the package providing the `btlewrap` module to `mitemp_bt` (potentially adding it to nixpkgs itself if it's not there yet). I think `met` might be enabled by default or something for weather info, not sure.
