From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Hide useless errors when waiting for zpool to be ready
Date: Thu, 18 Oct 2018 07:54:22 +0000
Message-ID: <48546.c430911405@nixpkgs.nixlore.dev>
In-Reply-To: <48546@nixpkgs.nixlore.dev>
References: <48546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48546#issuecomment-430911405
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb - Okay, I played around with redirection, and I think I have something working.  I'm thinking we create two FIFOs, like this little demo:
```shell
#!/usr/bin/dash

mkfifo /tmp/zfs-pool-ready.stdout.log.fifo
mkfifo /tmp/zfs-pool-ready.stderr.log.fifo

# In a subshell, redirect all output to the fifo.
(
  exec >/tmp/zfs-pool-ready.stdout.log.fifo 2>/tmp/zfs-pool-ready.stderr.log.fifo

  # Fake ZFS command
  echo "no pools available to import" >&2
  echo "some other error" >&2
  echo "MISSING"
) &

# Print the redirected stderr when filtered
grep -v "no pools available to import" </tmp/zfs-pool-ready.stderr.log.fifo >&2 &
grepJob=$!

# Read the standard input into a variable; this will exit on EOF
state="$(cat /tmp/zfs-pool-ready.stdout.log.fifo)"

# Wait for our stderr forwarder to finish before we continue
wait $grepJob

# Clean up
rm /tmp/zfs-pool-ready.stdout.log.fifo
rm /tmp/zfs-pool-ready.stderr.log.fifo

echo "state: $state"
```
Thoughts on an approach like this? It's a bit heavyweight, but it does allow us to independently filter stdout/stderr as necessary. I'll test it on a NixOS machine tomorrow, too.
