From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix failing NixOS tests
Date: Thu, 10 May 2018 14:22:15 +0000
Message-ID: <40257.c388068460@nixpkgs.nixlore.dev>
In-Reply-To: <40257@nixpkgs.nixlore.dev>
References: <40257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40257#issuecomment-388068460
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't look at the Home Assistant test in detail yet but I don't think any kind of real-time behavior can be reliably simulated on Hydra. Is the frequency of "time changed" events configurable? If yes, we can try to lower the frequency during the test - but will still have to ignore these errors to be sure.
