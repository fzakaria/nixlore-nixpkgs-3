From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Tue, 19 Jan 2016 12:25:55 +0000
Message-ID: <12459.c172836361@nixpkgs.nixlore.dev>
In-Reply-To: <12459@nixpkgs.nixlore.dev>
References: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459#issuecomment-172836361
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pay attention to `postfix-script` in `/libexec` -- it checks most permissions and reports errors. It took me quite some time to make it run warning-free. `0750` and `root:postdrop` would be nice -- it's strange it worked for me with `sudo -u nobody sendmail`, but `0700` sounds incorrect indeed .
