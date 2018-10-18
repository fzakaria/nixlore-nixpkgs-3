From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-journal-flush.service is blocking systemd-user-sessions.service,slowing down startup
Date: Thu, 18 Oct 2018 13:26:05 +0000
Message-ID: <48654.c431007403@nixpkgs.nixlore.dev>
In-Reply-To: <48654@nixpkgs.nixlore.dev>
References: <48654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48654#issuecomment-431007403
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be nixos-specific, but [defined in systemd upstream](https://github.com/systemd/systemd/blob/691d6f6d76c125120be1e996968eb9ecdd851012/units/systemd-journal-flush.service.in#L17). The unit appears to lack documentation explaining why it's necessary to flush the journal before starting user sessions however. I'd suggest creating an issue upstream. (feel free to comment if you feel that this needs to be reopened)
