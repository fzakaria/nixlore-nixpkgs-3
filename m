From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valgrind's memcheck reporting many false positives
Date: Fri, 19 May 2017 14:45:53 +0000
Message-ID: <25917.c302722584@nixpkgs.nixlore.dev>
In-Reply-To: <25917@nixpkgs.nixlore.dev>
References: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917#issuecomment-302722584
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the looks of it, libdrm actually contains [code](https://cgit.freedesktop.org/mesa/drm/tree/intel/intel_bufmgr_gem.c#n1219) that instructs valgrind to ignore some regions at runtime as opposed to using a simple suppression list, so this approach won't be possible.
