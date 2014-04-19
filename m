From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Sat, 19 Apr 2014 11:14:07 +0000
Message-ID: <2021.c40867063@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40867063
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the "plugin"-type cases are a different thing than libpng-apng case. That's because plugins are designed to be exchangeable without changing ABI, and we can do that by a wrapper without recompilation. (But you still need to check/ensure that e.g. libc is the same on both sides of the interface, otherwise the plugins tend to break.)

I have some initial plans for a user-friendly solution of these plugin-like cases. I'll polish it and propose; soon, I hope.
