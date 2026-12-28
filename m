From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] gnome: 51.1 -> 51.2
Date: Mon, 28 Dec 2026 00:20:40 +0000
Message-ID: <600515.c8134181917@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515#issuecomment-8134181917
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228002040.K7iCfISn4YAugsE0AchuFv6JHkF2E4DaSMbhkxSWjDE@z>

Just noticed that this causes libgsf to break on darwin (iconv-related failures of the new regression tests, see the [logs](https://github.com/thunze/nixpkgs-review-gha/actions/runs/52301536068/job/161792481342)). Needs investigation or a disable on darwin in case it isn't used much there or upstream doesn't support it.
