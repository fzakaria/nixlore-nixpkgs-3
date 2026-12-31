From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.11] pnpm_11_latest: init at 11.29.1
Date: Thu, 31 Dec 2026 11:04:31 +0000
Message-ID: <606962.c8252179810@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962#issuecomment-8252179810
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting the PRs related to the failing packages should fix them, I think we should include them here:
- https://github.com/NixOS/nixpkgs/pull/607459
- https://github.com/NixOS/nixpkgs/pull/607452 (can be backported separately as it uses `pnpm_12`)
- https://github.com/NixOS/nixpkgs/pull/608906
- [`fd45f35` (#604673)](https://github.com/NixOS/nixpkgs/pull/604673/changes/fd45f35b435d84b49ca3bb7ed5233bb99cec8b34) for `gitify`

The direction this PR takes by introducing `pnpm_11_latest` and pinning packages to it looks good, out of tree packages will still use the unchanged and vulnerable `pnpm_11`.
