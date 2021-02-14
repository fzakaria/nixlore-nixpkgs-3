From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Sun, 14 Feb 2021 21:50:30 +0000
Message-ID: <65109.c778847444@nixpkgs.nixlore.dev>
In-Reply-To: <65109@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#issuecomment-778847444
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arg0 was an artifact caused by Nix. The python builder wraps all the executables in `bin` and changes arg0 in doing so. The fix is to point the setting directly at the generated go binary instead of through the wrapper.
