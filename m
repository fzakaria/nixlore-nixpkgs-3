From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actkbd module: introduce services.actkbd.brightnessControl option
Date: Mon, 08 Apr 2019 19:37:54 +0000
Message-ID: <58609.c480976774@nixpkgs.nixlore.dev>
In-Reply-To: <58609@nixpkgs.nixlore.dev>
References: <58609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58609#issuecomment-480976774
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry for the late response :o
Unfortunately I cannot test this on my main laptop atm, but I did test `brightness.sh` with debug output:
```
$ ./brightness.sh + 10
bl_dev: /sys/class/backlight/intel_backlight
current: 7500
max: 7500
level: 750
next_level: 7500
$ ./brightness.sh - 200
bl_dev: /sys/class/backlight/intel_backlight
current: 7500
max: 7500
level: 15000
next_level: 1
$ ./brightness.sh - 50
bl_dev: /sys/class/backlight/intel_backlight
current: 7500
max: 7500
level: 3750
next_level: 3750
$ ./brightness.sh - 50
bl_dev: /sys/class/backlight/intel_backlight
current: 3750
max: 7500
level: 3750
next_level: 1
```
And it does work as expected :)

To make the script more robust I would also recommend to add something like the following (especially `nounset` might be useful):
```
set -o errexit
set -o nounset
```
Without `nounset`:
```
$ ./brightness.sh - a
bl_dev: /sys/class/backlight/intel_backlight
current: 3750
max: 7500
level: 0
next_level: 3750
$ ./brightness.sh - $
./brightness.sh: line 9: 7500 * $ / 100: syntax error: operand expected (error token is "$ / 100")
./brightness.sh: line 10: 3750 - : syntax error: operand expected (error token is "- ")
./brightness.sh: line 11: [: -gt: unary operator expected
./brightness.sh: line 13: [: -lt: unary operator expected
bl_dev: /sys/class/backlight/intel_backlight
current: 3750
max: 7500
level: 
next_level: 
```
With `nounset`:
```
$ ./brightness.sh - a
./brightness.sh: line 9: a: unbound variable
$ ./brightness.sh - $
./brightness.sh: line 9: 7500 * $ / 100: syntax error: operand expected (error token is "$ / 100")
./brightness.sh: line 10: level: unbound variable
```
`brightness.sh`:
```bash
#!/usr/bin/env bash

set -o errexit
set -o nounset

bl_dev=`echo /sys/class/backlight/*`
current=$(< $bl_dev/brightness)
max=$(< $bl_dev/max_brightness)
level=$(($max * $2 / 100))
next_level=$(($current $1 $level))
if [ $next_level -gt $max ]; then
  next_level=$max
elif [ $next_level -lt 1 ]; then
  next_level=1
fi
#echo $next_level > $bl_dev/brightness

echo "bl_dev: $bl_dev"
echo "current: $current"
echo "max: $max"
echo "level: $level"
echo "next_level: $next_level"
```
