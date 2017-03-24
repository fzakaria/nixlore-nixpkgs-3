From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to start on unstable
Date: Fri, 24 Mar 2017 15:16:28 +0000
Message-ID: <22811.c289051885@nixpkgs.nixlore.dev>
In-Reply-To: <22811@nixpkgs.nixlore.dev>
References: <22811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22811#issuecomment-289051885
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ steam
cp: reguläre Datei '/home/ronny/.local/share/Steam/bootstrap.tar.xz' kann nicht angelegt werden: Permission denied
/home/ronny/.local/share/Steam/steam.sh: Zeile 102: Keine Entsprechung: **:
```
```
$ ls /home/ronny/.local/share/Steam -la
insgesamt 2656
drwx------ 1 ronny users     164 24. Mär 15:59 .
drwxr-xr-x 1 ronny users     860 24. Mär 15:59 ..
-r--r--r-- 1 ronny users 2676956 24. Mär 15:59 bootstrap.tar.xz
drwx------ 1 ronny users      36 17. Nov 2015  linux32
-rw------- 1 ronny users     826 26. Nov 2013  steamdeps.txt
-rw------- 1 ronny users    8822 26. Nov 2013  steam_install_agreement.txt
-rwx------ 1 ronny users   22532 17. Nov 2015  steam.sh
drwx------ 1 ronny users      66 17. Nov 2015  ubuntu12_32
```
line 102 is in
```
function show_license_agreement()
{
	LICENSE="$STEAMROOT/steam_install_agreement.txt"
	if [ ! -f "$STEAMCONFIG/steam_install_agreement.txt" ]; then
		if [ ! -f "$LICENSE" ]; then
			show_message --error $"Couldn't find Steam install license agreement, aborting!"
			exit 1
		fi

		# See if they have been grandfathered in through the beta
		SSAVersion=$(find -L "$STEAMCONFIG/`detect_package`" -name sharedconfig.vdf -exec fgrep SSAVersion {} \;)

		if [ "$SSAVersion" != "" ]; then
			answer=accepted
		else
			answer=declined
			output=$(zenity --width 650 --height 500 --text-info --title=$"Steam Install Agreement" --filename="$LICENSE" --checkbox=$"I have read and accept these terms." 2>&1)
			STATUS=$?
			if echo $output | grep "status 1:" >/dev/null; then  # this is line 102
				# Zenity couldn't launch a window
				STATUS=-1
			fi
			case $STATUS in
			0)	# The agreement was accepted
				answer=accepted
				;;
			1)	# The agreement was declined
				;;
			*)	# zenity wasn't available, try a fallback
				tmpfile="$(mktemp || echo "/tmp/steam_message.txt")"
				command="more \"$LICENSE\" || cat \"$LICENSE\"; echo -n $'Do you accept the terms of this agreement? [y/N]: '; read input; if [ x\$input = xy -o x\$input = xY ]; then echo accepted >\"$tmpfile\"; fi"
				xterm -bg "#383635" -fg "#d1cfcd" -T $"Steam Install Agreement" -e "$command" || \
					/bin/bash -c "$command"
				if [ -f "$tmpfile" ]; then
					read answer <"$tmpfile"
					rm "$tmpfile"
				fi
				;;
			esac
			if [ "$answer" != "accepted" ]; then
				exit 0
			fi
		fi

		cp "$LICENSE" "$STEAMCONFIG"/
	fi
}```
