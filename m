From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Sat, 24 Dec 2016 03:09:01 +0000
Message-ID: <21327.c269066167@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-269066167
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that grsec doesn't allow that unshare call with CLONE_NEWUSER unless you're root or have equivalent capabilities.

> On Dec 23, 2016, at 20:20, Sophie Taylor <notifications@github.com> wrote:
>
> I don't speak Ruby.
>
> <snip>
>     $unshare.call CLONE_NEWNS
> <snip>
>     $mount.call nil, '/', nil, MS_REC | MS_SLAVE, nil
> <snip>
>     $unshare.call CLONE_NEWNS | CLONE_NEWUSER
> <snip>
>       write_file '/proc/self/setgroups', 'deny'
> <snip>
>     write_file '/proc/self/uid_map', "#{uid} #{uid} 1"
>     write_file '/proc/self/gid_map', "#{gid} #{gid} 1"
> <snip>
>   # Do rbind mounts.
>   mounts.each do |from, rto|
>     to = "#{root}/#{rto}"
>     FileUtils.mkdir_p to
>     $mount.call from, to, nil, MS_BIND | MS_REC, nil
>   end
>
>   # Don't make root private so privilege drops inside chroot are possible
>   File.chmod(0755, root)
> These things seem to be the issue - IIRC, grsec allows reading from /proc/self/, but does it allow writing to it?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
