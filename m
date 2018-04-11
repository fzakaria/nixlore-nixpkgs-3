From: "waern" <waern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Service should not fail when no renewal is necessary
Date: Wed, 11 Apr 2018 09:23:55 +0000
Message-ID: <38689.c380387044@nixpkgs.nixlore.dev>
In-Reply-To: <38689@nixpkgs.nixlore.dev>
References: <38689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38689#issuecomment-380387044
X-GitHub-Login: waern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I see now that the service already specifies `SuccessExitStatus = [ "0" "1" ]`. And testing it I see that it seems to behave correctly, so I don't know why I thought the service failed before. Maybe I confused the service status with the main process exit status when looking at the logs. Closing this.
