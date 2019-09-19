From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 14:00:40 +0000
Message-ID: <69088.c533144329@nixpkgs.nixlore.dev>
In-Reply-To: <69088@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#issuecomment-533144329
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the revision hash will not work as `fetchFromGitHub` is a fixed output derivation. Basically if there is an output in the store that has the hash given by `sha256` then it will not rebuild, even if the inputs have changed
