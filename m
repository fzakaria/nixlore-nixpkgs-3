From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Tue, 26 Apr 2016 11:17:43 +0000
Message-ID: <14999.c214706912@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-214706912
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, this shouldn't affect users of the read-only store option as this
doesn't cause the nix store to be directly mounted rw. This really only
happens for cases where you have a ro store and remount it rw.

On Tue, Apr 26, 2016, 4:13 AM William Kennington william@wkennington.com
wrote:

> The problem is that the grub path is relative to the mount point it exists
> on. Not root.
> 
> On Tue, Apr 26, 2016, 4:03 AM Tuomas Tynkkynen notifications@github.com
> wrote:
> 
> > We do have the nix.readOnlyStore option.
> > 
> > —
> > You are receiving this because you are subscribed to this thread.
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-214703320
