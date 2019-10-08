From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Tue, 08 Oct 2019 19:00:02 +0000
Message-ID: <70548.c539654913@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-539654913
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind. I can confirm that I can reproduce it. Here is the stage-1 log:
```
kernel: PM: Image signature found, resuming
kernel: PM: resume from hibernation
kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
kernel: OOM killer disabled.
kernel: PM: Marking nosave pages: [mem 0x00000000-0x00000fff]
kernel: PM: Marking nosave pages: [mem 0x0009f000-0x000fffff]
kernel: PM: Basic memory bitmaps created
kernel: PM: Using 1 thread(s) for decompression
kernel: PM: Loading and decompressing image data (138941 pages)...
kernel: PM: Image loading progress:   0%
kernel: PM: Image loading progress:  10%
kernel: PM: Image loading progress:  20%
kernel: PM: Image loading progress:  30%
kernel: PM: Image loading progress:  40%
kernel: PM: Image loading progress:  50%
kernel: PM: Image loading progress:  60%
kernel: PM: Image loading progress:  70%
kernel: PM: Image loading progress:  80%
kernel: PM: Image loading progress:  90%
kernel: PM: LZO decompression failed
kernel: PM: Read 555764 kbytes in 5.77 seconds (96.31 MB/s)
kernel: PM: Error -4 resuming
kernel: PM: Failed to load hibernation image, recovering.
```

P.S Disabling KMS and working from VGA console didn't help. Using `hibernate=nocompress` failed with -14 (-EFAULT). Hibernate from Windows works fine. Actually I was never able to hibernate from Fedora either, but for different reason. Suspend to RAM works fine, though.
