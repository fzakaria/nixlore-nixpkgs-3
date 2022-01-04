From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 10:59:45 +0000
Message-ID: <78880.c1004711986@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004711986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if someone could find out why `321 ERR MODULE CANT REPORT VOICES` occurs, that would be helpful. Maybe by digging through the [speechd source code](https://github.com/brailcom/speechd/blob/afb77a2c7f76a9fa1ebf3d2fb8976564bd384232/src/server/parse.c#L968). Or by trying speechd from [Nixpkgs repo at the time it worked](https://github.com/NixOS/nixpkgs/tree/HEAD@%7B2020-01-30T17:37:34Z%7D). Check its expression as well. Possibly it is connected with espeak-ng or mbrola backend changes. But `$(nix-build -A speechd --no-out-link)/bin/spd-say "Hello word! I am testing the speech dispatcher output modules."` does work so not everything is borked.
