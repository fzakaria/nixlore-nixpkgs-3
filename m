From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sat, 16 Jan 2016 17:17:36 +0000
Message-ID: <12203.c172230978@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-172230978
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If so, it could put its git clones onto a tmpfs prior to evaluation.

Let me second this opinion. My own experiments indicate that it could improve evaluation times by up to two orders of magnitude. Hydra only needs a shallow clone for the evaluation, so it wouldn't even take up that much memory.
