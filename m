From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make efivarfs read-only by default
Date: Sat, 30 Jan 2016 18:37:00 +0000
Message-ID: <12697.c177268783@nixpkgs.nixlore.dev>
In-Reply-To: <12697@nixpkgs.nixlore.dev>
References: <12697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12697#issuecomment-177268783
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. My arguments are:
- Vendors don't provide any information on whether their hardware actually implements the spec good enough (who would say that their hardware is shitty?), so you likely won't know you have broken firmware until it's too late;
- `rm -rf /` is more likely that you think. For example, I've run that to destroy my system before a system reinstall (because why not, I thought, I'll get to see what happens to the system and it's doomed anyway), and also inside our FHS chroot during debugging (which has `/sys` mounted). If I would have had broken hardware, I would have used another laptop now ~_^. `rm` shouldn't be able to brick a motherboard just like that, in my opinion;
- Steps required to protect people from that are trivial (add a line to `fstab` and patches to several pieces of software which actually write something to it, see above);
- Steps required to bypass this are also trivial (`mount -o rw,remount`).

Overall, I think effort and inconvenience for us would be low, while possible gratitude of people whose hardware we would save is priceless.
