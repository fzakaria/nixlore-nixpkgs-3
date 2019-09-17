From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Tue, 17 Sep 2019 18:20:39 +0000
Message-ID: <68820.c532341222@nixpkgs.nixlore.dev>
In-Reply-To: <68820@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820#issuecomment-532341222
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only possible (in my knowledge) are:
- keep the old package-json.lock
- generate node packages for Iosevka only
- generate node packages globally (in pkgs/development/node-packages)

What do you think is the best option ? I think the third one might be the best one but adding this much packages to node-packages might be an issue.

EDIT: It looks like it's harder to implement too. (we need to find which dependencies need to be copied, apart from the one specified in the package.json)
