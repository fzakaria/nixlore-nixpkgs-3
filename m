From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] masterpdfeditor: 5.1.12 -> 5.1.60
Date: Thu, 11 Oct 2018 12:55:43 +0000
Message-ID: <46579.c428944337@nixpkgs.nixlore.dev>
In-Reply-To: <46579@nixpkgs.nixlore.dev>
References: <46579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46579#issuecomment-428944337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai The "trick" must be this one: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-300481034, which unfortunately isn't enough - see https://github.com/NixOS/nixpkgs/pull/44047.

I poked through other changes referring to that issue, and am fine with adding the wrapper, with a comment above like in https://github.com/NixOS/nixpkgs/pull/43390/files#diff-c2877cd32bac930d3156eb07aa8821fdR62
(Although we should use `${lib.getBin qtbase}/${qtbase.qtPluginPrefix}` as mentioned by @ttuegel (and probably fix that in other places where the wrapping is done in a separate PR too))

@apeyroux can you update your PR with the comment and proper wrapping path?
