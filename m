From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Too slow downloads from cache
Date: Thu, 25 Jun 2015 14:08:10 +0000
Message-ID: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite often the downloads from cache.nixos.org do not go beyond 20KB/s. Restarting the https download sometimes improves it, sometimes not. It seems that there is some chance of getting a normal download (>2MB/s) or a stalled one (<20KB/s).

This makes it very annoying to run almost any nix-env operation. A simple installation of a program that requires, let's say, 20 downloads, may require 5 or 6 Ctrl-C and restart of the nix-env operation.

Here is the log of several attempts in a row to download a very specific file. I tried to stop the download after ~30s, when it was running at stalled speed. Never a "stalled connection" recovers to normal speed, neither a normal connection becomes "stalled". The character of the connection seems determined since its start, and never changes:
```
[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 46 8187k   46 3784k    0     0  2398k      0  0:00:03  0:00:01  0:00:02 2399k^C

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 8187k  100 8187k    0     0  1336k      0  0:00:06  0:00:06 --:--:-- 1840k

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 8187k  100 8187k    0     0  4783k      0  0:00:01  0:00:01 --:--:-- 4788k

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  6 8187k    6  510k    0     0  17044      0  0:08:11  0:00:30  0:07:41 20660^C

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 8187k  100 8187k    0     0  5311k      0  0:00:01  0:00:01 --:--:-- 5313k

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 8187k  100 8187k    0     0  2976k      0  0:00:02  0:00:02 --:--:-- 2976k

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 8187k  100 8187k    0     0  6914k      0  0:00:01  0:00:01 --:--:-- 6921k

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  8 8187k    8  655k    0     0  21520      0  0:06:29  0:00:31  0:05:58 22536^C

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  8 8187k    8  661k    0     0  13877      0  0:10:04  0:00:48  0:09:16 10167^C

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 26 8187k   26 2205k    0     0  22774      0  0:06:08  0:01:39  0:04:29 24474^C

[user@machine:~/nixpkgs]$ curl https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 8187k  100 8187k    0     0  6828k      0  0:00:01  0:00:01 --:--:-- 6834k
```
Our big set of NixOS computers are behind this IP address: 84.89.61.89. There we experience this problem since more than one month ago.

I cannot reproduce the behaviour from some other IPs of the same city, like: 47.61.242.149.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8502
