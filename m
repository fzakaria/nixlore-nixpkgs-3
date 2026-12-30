From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: don't propagate breeze-icons dev output
Date: Wed, 30 Dec 2026 11:12:42 +0000
Message-ID: <605144.c8219005563@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144#issuecomment-8219005563
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your experiments. For now I moved the deps back to `propagatedBuildInputs`, to keep the themes and the `hicolor-icon-theme` setup hook available transitively and stay consistent with the docs. This pulls `hicolor-icon-theme.dev` into the runtime closure, which isn't nice, but it's negligible in this case (it only adds ~3 KiB)
