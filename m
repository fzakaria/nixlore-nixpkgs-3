From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws_shell: init at 0.1.0
Date: Mon, 08 Feb 2016 10:45:50 +0000
Message-ID: <12824.c181301524@nixpkgs.nixlore.dev>
In-Reply-To: <12824@nixpkgs.nixlore.dev>
References: <12824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12824#issuecomment-181301524
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the tests AWSShell tries to load `awsshellrc`. When it doesn't exist, it tries to create the file based on a template. This fails, because it is apparently now allowed to write into $HOME (`/homeless-shelter`).
This is quite a common reason for tests to fail. See #12591
