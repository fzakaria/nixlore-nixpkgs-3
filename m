From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Sat, 24 Dec 2016 01:20:51 +0000
Message-ID: <21327.c269062301@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-269062301
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't speak Ruby.
``` ruby
<snip>
    $unshare.call CLONE_NEWNS
<snip>
    $mount.call nil, '/', nil, MS_REC | MS_SLAVE, nil
<snip>
    $unshare.call CLONE_NEWNS | CLONE_NEWUSER
<snip>
      write_file '/proc/self/setgroups', 'deny'
<snip>
    write_file '/proc/self/uid_map', "#{uid} #{uid} 1"
    write_file '/proc/self/gid_map', "#{gid} #{gid} 1"
<snip>
  # Do rbind mounts.
  mounts.each do |from, rto|
    to = "#{root}/#{rto}"
    FileUtils.mkdir_p to
    $mount.call from, to, nil, MS_BIND | MS_REC, nil
  end

  # Don't make root private so privilege drops inside chroot are possible
  File.chmod(0755, root)
```
These things seem to be the issue - IIRC, grsec allows reading from /proc/self/, but does it allow writing to it?
