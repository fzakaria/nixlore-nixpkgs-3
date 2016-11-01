From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vnstat fails to start on unstable
Date: Tue, 01 Nov 2016 12:30:10 +0000
Message-ID: <20042.c257554800@nixpkgs.nixlore.dev>
In-Reply-To: <20042@nixpkgs.nixlore.dev>
References: <20042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20042#issuecomment-257554800
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you ran the executable directly as an unprivileged user? I think failure in that case is expected, if the daemon needs to write to system directories. Either configure vnstat to write somewhere else or use the proposed vnstat module https://github.com/NixOS/nixpkgs/pull/19809
