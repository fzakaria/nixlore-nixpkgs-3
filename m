From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Port tests to Python
Date: Tue, 05 Nov 2019 10:55:57 +0000
Message-ID: <72810.rc342499004@nixpkgs.nixlore.dev>
In-Reply-To: <72810.rc342408321@nixpkgs.nixlore.dev>
References: <72810@nixpkgs.nixlore.dev> <72810.rc342408321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72810#discussion_r342499004
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -642,6 +642,14 @@ def wait_for_x(self):
>                  if status == 0:
>                      return
>  
> +    def copy_file_from_host(self, source, target):
> +        """Copies the file located at source path to the target path.
> +        Note: "source" is equivalent to "from", "target" is equivalent to "to" in the Perl script

Moreover this function is only used in the openssh test, so I'll remove the change completely.
