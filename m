From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try a different mirror if the original returned unexpected contents
Date: Tue, 11 Jul 2017 10:14:36 +0000
Message-ID: <2284.c314399661@nixpkgs.nixlore.dev>
In-Reply-To: <2284@nixpkgs.nixlore.dev>
References: <2284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2284#issuecomment-314399661
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My feeling is that the suggested behavior is undesirable. If a file was modified upstream, I want Nix to fail with a checksum error;  I don't want it to silently fall back to other source thereby hiding the issue. If anything, I feel that the more failure-tolerant behavior could be enabled through some config option for those who want that for some reason. Anyhow, in the absence of any recent activity and no-one volunteering to actually implement the necessary changes, I'm closing this ticket for the time being. If someone were to submit a PR that addresses this topic, then that would be more than welcome!
