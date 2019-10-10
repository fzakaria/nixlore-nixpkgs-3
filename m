From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vixie cron email not accepted by gmail
Date: Thu, 10 Oct 2019 11:29:11 +0000
Message-ID: <70562.c540527265@nixpkgs.nixlore.dev>
In-Reply-To: <70562@nixpkgs.nixlore.dev>
References: <70562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70562#issuecomment-540527265
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse The nicest solution I've seen is that some crons support a `MAILFROM` environment variable, analogous to `MAILTO`, which is simply filled in as the `From:` email address. NixOS could expose a `mailfrom` attribute on cron similar to the existing `mailto` attribute.

My patch above is sufficient but obviously not as flexible as `MAILFROM`.
