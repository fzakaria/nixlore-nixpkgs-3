From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 49.0.2626.75 -> 50.0.2661.26 for CVE-2016-1643 CVE-2016-1644 CVE-2016-1645
Date: Fri, 11 Mar 2016 16:09:00 +0000
Message-ID: <13821.c195430397@nixpkgs.nixlore.dev>
In-Reply-To: <13821@nixpkgs.nixlore.dev>
References: <13821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13821#issuecomment-195430397
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These syntax errors are because we're precompiling the Python files before building (597373bbd5ca3237f3b198c150cf7dbb63183fb1), so maybe we should send that output completely to `/dev/null` to avoid confusion for others.
