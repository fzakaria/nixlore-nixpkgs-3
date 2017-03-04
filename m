From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Sat, 04 Mar 2017 01:26:02 +0000
Message-ID: <23431.c284114589@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284114589
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extra info:

@cleverca22 helped investigate last night, and it seemed that `named` would crash but it wouldn't be cleaned up, and was marked `<defunct>` in `ps aux`; but the systemd unit was marked as `running (active)`.
