From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd not starting
Date: Sun, 12 Nov 2017 11:47:31 +0000
Message-ID: <31485.c343731426@nixpkgs.nixlore.dev>
In-Reply-To: <31485@nixpkgs.nixlore.dev>
References: <31485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31485#issuecomment-343731426
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, yes, but in a way that doesn't introduce race. Consider if multiple services have their own copy of "chmod xyz /var/spool" and one of them starts diverging from the other. Now we have a race. So I think if we agree that each service should chmod, it should be done via an utility function provided by NixOS.
