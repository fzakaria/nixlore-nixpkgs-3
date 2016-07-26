From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual page validation & generation is getting too slow
Date: Tue, 26 Jul 2016 08:36:07 +0000
Message-ID: <17261.c235198472@nixpkgs.nixlore.dev>
In-Reply-To: <17261@nixpkgs.nixlore.dev>
References: <17261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17261#issuecomment-235198472
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally changing the system configuration should not trigger a rebuild of the manual (so the manual/manpages will be fetched from the binary cache). If that does happen, it's usually caused by something like an option default depending on an option value.
