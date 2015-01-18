From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 14:22:50 +0000
Message-ID: <5825.c70409964@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70409964
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit unsure if this is a good idea. Traditional rc.local was being run synchronously in a particular phase of the boot, typically towards the end. This PR adds a rc.local that will run asynchronously _somewhere_ during the boot (after network.target). How does one know what is available and what is not at the time rc.local is run?

Is it intentional to mask errors with "exit 0"? I personally would prefer to get notified if the script fails, not hide the fact.
