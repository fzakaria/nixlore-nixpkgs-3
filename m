From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Wed, 21 Dec 2016 23:41:14 +0000
Message-ID: <21345.c268675157@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268675157
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel It's too late, I was interested in how to measure this ~_^.

Here's my script (EDIT: updated to do warmup of helper utilities):
```
#!/bin/sh

for i in `seq 1 10`; do
  # Drop caches
  echo 3 | sudo tee /proc/sys/vm/drop_caches >/dev/null
  # Warmup
  xdotool >/dev/null 2>&1
  grep >/dev/null 2>&1
  sleep >/dev/null 2>&1
  killall >/dev/null 2>&1
  # Actual experiment
  time -f 'ELAPSED: %e' result/bin/dolphin >/dev/null &
  # Wait for window to show up
  while true; do
    win=$(xdotool getactivewindow)
    if xdotool getwindowname $win | grep -q Dolphin; then
      break
    fi
    sleep 0.05
  done
  # Kill the app
  killall -9 dolphin
done
```

Results for my machine:
```
ELAPSED: 1.91
ELAPSED: 1.77
ELAPSED: 1.79
ELAPSED: 1.87
ELAPSED: 1.78
ELAPSED: 1.78
ELAPSED: 1.87
ELAPSED: 1.87
ELAPSED: 1.87
ELAPSED: 1.88
```

This is big but manageable if this is a cold boot. I'll postpone measurements in a VM until your experiment with symlink farm. Notice that this is still a very crude measurement (`sleep 0.1` is used to wait).
