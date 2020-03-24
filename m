From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Tue, 24 Mar 2020 15:37:49 +0000
Message-ID: <49415.c603313073@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-603313073
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 @Gabriel439 would setting `stopIfChanged = false;` fix this issue for you?   

Maybe we close this by documenting this better?   "If you want transactional stops & starts, please set stopIfChanged = false" .

"If you want to sacrifice transactionality for  usecase where ExecStop is in the old generation and ExecStart is in the new, please leave it to the default `true`"



Maybe also defaulting to `false` is just the better option here... But I'm not sure.
