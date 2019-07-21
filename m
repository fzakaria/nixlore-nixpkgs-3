From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Revert "bazel: drop absolute Python path"
Date: Sun, 21 Jul 2019 09:52:16 +0000
Message-ID: <65137.c513539671@nixpkgs.nixlore.dev>
In-Reply-To: <65137@nixpkgs.nixlore.dev>
References: <65137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65137#issuecomment-513539671
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break promise that Bazel gives about reproducibility. When in `buildBazelPackage` Nix ensures it for us but otherwise we'd be better not touching it...
