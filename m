From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installation fails on macOS High Sierra 10.13.2
Date: Tue, 02 Jan 2018 22:27:36 +0000
Message-ID: <33308.c354892064@nixpkgs.nixlore.dev>
In-Reply-To: <33308@nixpkgs.nixlore.dev>
References: <33308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33308#issuecomment-354892064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output when I used `bash -x install-darwin-multi-user`

```
+ set -eu
+ set -o pipefail
+ readonly 'ESC=\033[0m'
+ ESC='\033[0m'
+ readonly 'BOLD=\033[38;1m'
+ BOLD='\033[38;1m'
+ readonly 'BLUE=\033[38;34m'
+ BLUE='\033[38;34m'
+ readonly 'BLUE_UL=\033[38;4;34m'
+ BLUE_UL='\033[38;4;34m'
+ readonly 'GREEN=\033[38;32m'
+ GREEN='\033[38;32m'
+ readonly 'GREEN_UL=\033[38;4;32m'
+ GREEN_UL='\033[38;4;32m'
+ readonly 'RED=\033[38;31m'
+ RED='\033[38;31m'
+ readonly 'RED_UL=\033[38;4;31m'
+ RED_UL='\033[38;4;31m'
+ readonly 'YELLOW=\033[38;33m'
+ YELLOW='\033[38;33m'
+ readonly 'YELLOW_UL=\033[38;4;33m'
+ YELLOW_UL='\033[38;4;33m'
++ sysctl -n hw.ncpu
+ readonly CORES=4
+ CORES=4
+ readonly NIX_USER_COUNT=4
+ NIX_USER_COUNT=4
+ readonly NIX_BUILD_GROUP_ID=30000
+ NIX_BUILD_GROUP_ID=30000
+ readonly NIX_BUILD_GROUP_NAME=nixbld
+ NIX_BUILD_GROUP_NAME=nixbld
+ readonly NIX_FIRST_BUILD_UID=30001
+ NIX_FIRST_BUILD_UID=30001
+ readonly NIX_ROOT=/nix
+ NIX_ROOT=/nix
+ readonly PLIST_DEST=/Library/LaunchDaemons/org.nixos.nix-daemon.plist
+ PLIST_DEST=/Library/LaunchDaemons/org.nixos.nix-daemon.plist
+ PROFILE_TARGETS=("/etc/profile" "/etc/bashrc" "/etc/zshrc")
+ readonly PROFILE_TARGETS
+ readonly PROFILE_BACKUP_SUFFIX=.backup-before-nix
+ PROFILE_BACKUP_SUFFIX=.backup-before-nix
+ readonly PROFILE_NIX_FILE=/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
+ PROFILE_NIX_FILE=/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
+ readonly NIX_INSTALLED_NIX=/nix/store/hwpp7kia2f0in5ns2hiw41q38k30jpj2-nix-1.11.16
+ NIX_INSTALLED_NIX=/nix/store/hwpp7kia2f0in5ns2hiw41q38k30jpj2-nix-1.11.16
+ readonly NIX_INSTALLED_CACERT=/nix/store/8ca0lb0m2xi4n4kbkvh4szb4wj7nfxiy-nss-cacert-3.32.1
+ NIX_INSTALLED_CACERT=/nix/store/8ca0lb0m2xi4n4kbkvh4szb4wj7nfxiy-nss-cacert-3.32.1
++ dirname install-darwin-multi-user
+ readonly EXTRACTED_NIX_PATH=.
+ EXTRACTED_NIX_PATH=.
+ readonly ROOT_HOME=/var/root
+ ROOT_HOME=/var/root
+ '[' -t 0 ']'
+ readonly IS_HEADLESS=no
+ IS_HEADLESS=no
++ mktemp -d -t tmp.XXXXXXXXXX
+ readonly SCRATCH=/var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM
+ SCRATCH=/var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM
+ trap finish_fail EXIT
+ main
+ welcome_to_nix
+ ok 'Welcome to the Multi-User Nix Installation'
+ _textout '\033[38;32m' 'Welcome to the Multi-User Nix Installation'
+ echo -en '\033[38;32m'
[38;32m+ shift
+ '[' 'Welcome to the Multi-User Nix Installation' = '' ']'
+ echo 'Welcome to the Multi-User Nix Installation'
Welcome to the Multi-User Nix Installation
+ echo -en '\033[0m'
[0m+ cat

This installation tool will set up your computer with the Nix package
manager. This will happen in a few stages:

1. Make sure your computer doesn't already have Nix. If it does, I
   will show you instructions on how to clean up your old one.

2. Show you what we are going to install and where. Then we will ask
   if you are ready to continue.

3. Create the system users and groups that the Nix daemon uses to run
   builds.

4. Perform the basic installation of the Nix files daemon.

5. Configure your shell to import special Nix Profile files, so you
   can use Nix.

6. Start the Nix daemon.

+ ui_confirm 'Would you like to see a more detailed list of what we will do?'
+ _textout '\033[38;32m\033[38;4;32m' 'Would you like to see a more detailed list of what we will do?'
+ echo -en '\033[38;32m\033[38;4;32m'
[38;32m[38;4;32m+ shift
+ '[' 'Would you like to see a more detailed list of what we will do?' = '' ']'
+ echo 'Would you like to see a more detailed list of what we will do?'
Would you like to see a more detailed list of what we will do?
+ echo -en '\033[0m'
[0m+ headless
+ '[' no = yes ']'
+ return 1
+ local 'prompt=[y/n] '
+ echo -n '[y/n] '
[y/n] + read -r y
+ '[' y = y ']'
+ echo ''

+ return 0
+ cat

We will:

 - make sure your computer doesn't already have Nix files
   (if it does, I  will tell you how to clean them up.)
 - create local users (see the list above for the users we'll make)
 - create a local group (nixbld)
 - install Nix in to /nix
 - create a configuration file in /etc/nix
 - set up the "default profile" by creating some Nix-related files in
   /var/root
+ for profile_target in '"${PROFILE_TARGETS[@]}"'
+ '[' -e /etc/profile ']'
+ cat
 - back up /etc/profile to /etc/profile.backup-before-nix
 - update /etc/profile to include some Nix configuration
+ for profile_target in '"${PROFILE_TARGETS[@]}"'
+ '[' -e /etc/bashrc ']'
+ cat
 - back up /etc/bashrc to /etc/bashrc.backup-before-nix
 - update /etc/bashrc to include some Nix configuration
+ for profile_target in '"${PROFILE_TARGETS[@]}"'
+ '[' -e /etc/zshrc ']'
+ cat
 - back up /etc/zshrc to /etc/zshrc.backup-before-nix
 - update /etc/zshrc to include some Nix configuration
+ cat
 - load and start a LaunchDaemon (at /Library/LaunchDaemons/org.nixos.nix-daemon.plist) for nix-daemon

+ ui_confirm 'Ready to continue?'
+ _textout '\033[38;32m\033[38;4;32m' 'Ready to continue?'
+ echo -en '\033[38;32m\033[38;4;32m'
[38;32m[38;4;32m+ shift
+ '[' 'Ready to continue?' = '' ']'
+ echo 'Ready to continue?'
Ready to continue?
+ echo -en '\033[0m'
[0m+ headless
+ '[' no = yes ']'
+ return 1
+ local 'prompt=[y/n] '
+ echo -n '[y/n] '
[y/n] + read -r y
+ '[' y = y ']'
+ echo ''

+ return 0
+ chat_about_sudo
+ header 'let'\''s talk about sudo'
+ follow=---------------------------------------------------------
++ echo '---- let'\''s talk about sudo ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- let'\''s talk about sudo -----------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- let'\''s talk about sudo -----------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- let'\''s talk about sudo -----------------------------------------------------' = '' ']'
+ echo '---- let'\''s talk about sudo -----------------------------------------------------'
---- let's talk about sudo -----------------------------------------------------
+ echo -en '\033[0m'
[0m+ headless
+ '[' no = yes ']'
+ return 1
+ cat
This script is going to call sudo a lot. Every time we do, it'll
output exactly what it'll do, and why.

Just like this:
+ __sudo 'to demonstrate how our sudo prompts look' echo 'this is a sudo prompt'
+ local 'expl=to demonstrate how our sudo prompts look'
+ local cmd=echo
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' echo
    $ sudo echo
+ echo ''

+ echo 'to demonstrate how our sudo prompts look'
to demonstrate how our sudo prompts look
+ echo ''

+ return 0
+ cat

This might look scary, but everything can be undone by running just a
few commands. We used to ask you to confirm each time sudo ran, but it
was too many times. Instead, I'll just ask you this one time:

+ ui_confirm 'Can we use sudo?'
+ _textout '\033[38;32m\033[38;4;32m' 'Can we use sudo?'
+ echo -en '\033[38;32m\033[38;4;32m'
[38;32m[38;4;32m+ shift
+ '[' 'Can we use sudo?' = '' ']'
+ echo 'Can we use sudo?'
Can we use sudo?
+ echo -en '\033[0m'
[0m+ headless
+ '[' no = yes ']'
+ return 1
+ local 'prompt=[y/n] '
+ echo -n '[y/n] '
[y/n] + read -r y
+ '[' y = y ']'
+ echo ''

+ return 0
+ ok 'Yay! Thanks! Let'\''s get going!'
+ _textout '\033[38;32m' 'Yay! Thanks! Let'\''s get going!'
+ echo -en '\033[38;32m'
[38;32m+ shift
+ '[' 'Yay! Thanks! Let'\''s get going!' = '' ']'
+ echo 'Yay! Thanks! Let'\''s get going!'
Yay! Thanks! Let's get going!
+ echo -en '\033[0m'
[0m+ '[' '' = '' ']'
+ validate_starting_assumptions
++ uname -s
+ '[' Darwin '!=' Darwin ']'
+ '[' 502 -eq 0 ']'
+ type nix-env
+ pgrep nix-daemon
+ '[' '' '!=' '' ']'
+ echo ''
+ grep -qE '(nix/var/nix|nix-profile)'
+ for file in '~/.bash_profile' '~/.bash_login' '~/.profile' '~/.zshenv' '~/.zprofile' '~/.zshrc' '~/.zlogin'
+ '[' -f /Users/mel/.bash_profile ']'
+ grep -l '^[^#].*.nix-profile' /Users/mel/.bash_profile
+ for file in '~/.bash_profile' '~/.bash_login' '~/.profile' '~/.zshenv' '~/.zprofile' '~/.zshrc' '~/.zlogin'
+ '[' -f /Users/mel/.bash_login ']'
+ for file in '~/.bash_profile' '~/.bash_login' '~/.profile' '~/.zshenv' '~/.zprofile' '~/.zshrc' '~/.zlogin'
+ '[' -f /Users/mel/.profile ']'
+ grep -l '^[^#].*.nix-profile' /Users/mel/.profile
+ for file in '~/.bash_profile' '~/.bash_login' '~/.profile' '~/.zshenv' '~/.zprofile' '~/.zshrc' '~/.zlogin'
+ '[' -f /Users/mel/.zshenv ']'
+ grep -l '^[^#].*.nix-profile' /Users/mel/.zshenv
+ for file in '~/.bash_profile' '~/.bash_login' '~/.profile' '~/.zshenv' '~/.zprofile' '~/.zshrc' '~/.zlogin'
+ '[' -f /Users/mel/.zprofile ']'
+ for file in '~/.bash_profile' '~/.bash_login' '~/.profile' '~/.zshenv' '~/.zprofile' '~/.zshrc' '~/.zlogin'
+ '[' -f /Users/mel/.zshrc ']'
+ grep -l '^[^#].*.nix-profile' /Users/mel/.zshrc
+ for file in '~/.bash_profile' '~/.bash_login' '~/.profile' '~/.zshenv' '~/.zprofile' '~/.zshrc' '~/.zlogin'
+ '[' -f /Users/mel/.zlogin ']'
+ grep -l '^[^#].*.nix-profile' /Users/mel/.zlogin
+ '[' -d /nix ']'
+ '[' -d /etc/nix ']'
+ for profile_target in '"${PROFILE_TARGETS[@]}"'
+ '[' -e /etc/profile.backup-before-nix ']'
+ grep -qi nix /etc/profile
+ for profile_target in '"${PROFILE_TARGETS[@]}"'
+ '[' -e /etc/bashrc.backup-before-nix ']'
+ grep -qi nix /etc/bashrc
+ for profile_target in '"${PROFILE_TARGETS[@]}"'
+ '[' -e /etc/zshrc.backup-before-nix ']'
+ grep -qi nix /etc/zshrc
+ danger_paths=("$ROOT_HOME/.nix-defexpr" "$ROOT_HOME/.nix-channels" "$ROOT_HOME/.nix-profile")
+ for danger_path in '"${danger_paths[@]}"'
+ _sudo 'making sure that /var/root/.nix-defexpr doesn'\''t exist' test -e /var/root/.nix-defexpr
+ local 'expl=making sure that /var/root/.nix-defexpr doesn'\''t exist'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'making sure that /var/root/.nix-defexpr doesn'\''t exist' 'test -e /var/root/.nix-defexpr'
+ local 'expl=making sure that /var/root/.nix-defexpr doesn'\''t exist'
+ local 'cmd=test -e /var/root/.nix-defexpr'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'test -e /var/root/.nix-defexpr'
    $ sudo test -e /var/root/.nix-defexpr
+ echo ''

+ echo 'making sure that /var/root/.nix-defexpr doesn'\''t exist'
making sure that /var/root/.nix-defexpr doesn't exist
+ echo ''

+ return 0
+ sudo test -e /var/root/.nix-defexpr
+ for danger_path in '"${danger_paths[@]}"'
+ _sudo 'making sure that /var/root/.nix-channels doesn'\''t exist' test -e /var/root/.nix-channels
+ local 'expl=making sure that /var/root/.nix-channels doesn'\''t exist'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'making sure that /var/root/.nix-channels doesn'\''t exist' 'test -e /var/root/.nix-channels'
+ local 'expl=making sure that /var/root/.nix-channels doesn'\''t exist'
+ local 'cmd=test -e /var/root/.nix-channels'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'test -e /var/root/.nix-channels'
    $ sudo test -e /var/root/.nix-channels
+ echo ''

+ echo 'making sure that /var/root/.nix-channels doesn'\''t exist'
making sure that /var/root/.nix-channels doesn't exist
+ echo ''

+ return 0
+ sudo test -e /var/root/.nix-channels
+ for danger_path in '"${danger_paths[@]}"'
+ _sudo 'making sure that /var/root/.nix-profile doesn'\''t exist' test -e /var/root/.nix-profile
+ local 'expl=making sure that /var/root/.nix-profile doesn'\''t exist'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'making sure that /var/root/.nix-profile doesn'\''t exist' 'test -e /var/root/.nix-profile'
+ local 'expl=making sure that /var/root/.nix-profile doesn'\''t exist'
+ local 'cmd=test -e /var/root/.nix-profile'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'test -e /var/root/.nix-profile'
    $ sudo test -e /var/root/.nix-profile
+ echo ''

+ echo 'making sure that /var/root/.nix-profile doesn'\''t exist'
making sure that /var/root/.nix-profile doesn't exist
+ echo ''

+ return 0
+ sudo test -e /var/root/.nix-profile
+ setup_report
+ header 'hardware report'
+ follow=---------------------------------------------------------
++ echo '---- hardware report ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- hardware report -----------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- hardware report -----------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- hardware report -----------------------------------------------------------' = '' ']'
+ echo '---- hardware report -----------------------------------------------------------'
---- hardware report -----------------------------------------------------------
+ echo -en '\033[0m'
[0m+ row '           Cores' 4
+ printf '\033[38;1m%s\033[0m:\t%s\n' '           Cores' 4
[38;1m           Cores[0m:	4
+ header 'Nix config report'
+ follow=---------------------------------------------------------
++ echo '---- Nix config report ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- Nix config report ---------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- Nix config report ---------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- Nix config report ---------------------------------------------------------' = '' ']'
+ echo '---- Nix config report ---------------------------------------------------------'
---- Nix config report ---------------------------------------------------------
+ echo -en '\033[0m'
[0m+ row '        Temp Dir' /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM
+ printf '\033[38;1m%s\033[0m:\t%s\n' '        Temp Dir' /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM
[38;1m        Temp Dir[0m:	/var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM
+ row '        Nix Root' /nix
+ printf '\033[38;1m%s\033[0m:\t%s\n' '        Nix Root' /nix
[38;1m        Nix Root[0m:	/nix
+ row '     Build Users' 4
+ printf '\033[38;1m%s\033[0m:\t%s\n' '     Build Users' 4
[38;1m     Build Users[0m:	4
+ row '  Build Group ID' 30000
+ printf '\033[38;1m%s\033[0m:\t%s\n' '  Build Group ID' 30000
[38;1m  Build Group ID[0m:	30000
+ row 'Build Group Name' nixbld
+ printf '\033[38;1m%s\033[0m:\t%s\n' 'Build Group Name' nixbld
[38;1mBuild Group Name[0m:	nixbld
+ '[' '' '!=' '' ']'
+ subheader 'build users:'
+ echo ''

+ _textout '\033[38;4;34m' 'build users:'
+ echo -en '\033[38;4;34m'
[38;4;34m+ shift
+ '[' 'build users:' = '' ']'
+ echo 'build users:'
build users:
+ echo -en '\033[0m'
[0m+ row '    Username' UID
+ printf '\033[38;1m%s\033[0m:\t%s\n' '    Username' UID
[38;1m    Username[0m:	UID
++ seq 1 4
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
++ nix_user_for_core 1
++ printf nixbld%d 1
++ nix_uid_for_core 1
++ echo 30001
+ row '     nixbld1' 30001
+ printf '\033[38;1m%s\033[0m:\t%s\n' '     nixbld1' 30001
[38;1m     nixbld1[0m:	30001
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
++ nix_user_for_core 2
++ printf nixbld%d 2
++ nix_uid_for_core 2
++ echo 30002
+ row '     nixbld2' 30002
+ printf '\033[38;1m%s\033[0m:\t%s\n' '     nixbld2' 30002
[38;1m     nixbld2[0m:	30002
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
++ nix_user_for_core 3
++ printf nixbld%d 3
++ nix_uid_for_core 3
++ echo 30003
+ row '     nixbld3' 30003
+ printf '\033[38;1m%s\033[0m:\t%s\n' '     nixbld3' 30003
[38;1m     nixbld3[0m:	30003
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
++ nix_user_for_core 4
++ printf nixbld%d 4
++ nix_uid_for_core 4
++ echo 30004
+ row '     nixbld4' 30004
+ printf '\033[38;1m%s\033[0m:\t%s\n' '     nixbld4' 30004
[38;1m     nixbld4[0m:	30004
+ echo ''

+ ui_confirm 'Ready to continue?'
+ _textout '\033[38;32m\033[38;4;32m' 'Ready to continue?'
+ echo -en '\033[38;32m\033[38;4;32m'
[38;32m[38;4;32m+ shift
+ '[' 'Ready to continue?' = '' ']'
+ echo 'Ready to continue?'
Ready to continue?
+ echo -en '\033[0m'
[0m+ headless
+ '[' no = yes ']'
+ return 1
+ local 'prompt=[y/n] '
+ echo -n '[y/n] '
[y/n] + read -r y
+ '[' y = y ']'
+ echo ''

+ return 0
+ create_build_group
+ local primary_group_id
+ task 'Setting up the build group nixbld'
+ echo ''

+ ok '~~> Setting up the build group nixbld'
+ _textout '\033[38;32m' '~~> Setting up the build group nixbld'
+ echo -en '\033[38;32m'
[38;32m+ shift
+ '[' '~~> Setting up the build group nixbld' = '' ']'
+ echo '~~> Setting up the build group nixbld'
~~> Setting up the build group nixbld
+ echo -en '\033[0m'
[0m+ /usr/bin/dscl . -read /Groups/nixbld
++ dsclattr /Groups/nixbld PrimaryGroupID
++ /usr/bin/dscl . -read /Groups/nixbld
++ awk '/PrimaryGroupID/ { print $2 }'
+ primary_group_id=30000
+ '[' 30000 -ne 30000 ']'
+ row '            Exists' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '            Exists' Yes
[38;1m            Exists[0m:	Yes
+ create_build_users
++ seq 1 4
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
+ create_build_user_for_core 1
+ local coreid
+ local username
+ local uid
+ coreid=1
++ nix_user_for_core 1
++ printf nixbld%d 1
+ username=nixbld1
++ nix_uid_for_core 1
++ echo 30001
+ uid=30001
+ dsclpath=/Users/nixbld1
+ task 'Setting up the build user nixbld1'
+ echo ''

+ ok '~~> Setting up the build user nixbld1'
+ _textout '\033[38;32m' '~~> Setting up the build user nixbld1'
+ echo -en '\033[38;32m'
[38;32m+ shift
+ '[' '~~> Setting up the build user nixbld1' = '' ']'
+ echo '~~> Setting up the build user nixbld1'
~~> Setting up the build user nixbld1
+ echo -en '\033[0m'
[0m+ /usr/bin/dscl . -read /Users/nixbld1
++ dsclattr /Users/nixbld1 UniqueID
++ /usr/bin/dscl . -read /Users/nixbld1
++ awk '/UniqueID/ { print $2 }'
+ actual_uid=30001
+ '[' 30001 -ne 30001 ']'
+ row '            Exists' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '            Exists' Yes
[38;1m            Exists[0m:	Yes
++ dsclattr /Users/nixbld1 IsHidden
++ /usr/bin/dscl . -read /Users/nixbld1
++ awk '/IsHidden/ { print $2 }'
+ '[' 1 = 1 ']'
+ row '          IsHidden' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          IsHidden' Yes
[38;1m          IsHidden[0m:	Yes
++ dsclattr /Users/nixbld1 NFSHomeDirectory
++ /usr/bin/dscl . -read /Users/nixbld1
++ awk '/NFSHomeDirectory/ { print $2 }'
+ '[' /var/empty = /var/empty ']'
+ row '          NFSHomeDirectory' /var/empty
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          NFSHomeDirectory' /var/empty
[38;1m          NFSHomeDirectory[0m:	/var/empty
++ dsclattr /Users/nixbld1 RealName
++ /usr/bin/dscl . -read /Users/nixbld1
++ awk '/RealName/ { print $2 }'
+ '[' '' = 'Nix build user 1' ']'
+ _sudo 'in order to give nixbld1 a useful name' /usr/bin/dscl . -create /Users/nixbld1 RealName 'Nix build user 1'
+ local 'expl=in order to give nixbld1 a useful name'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'in order to give nixbld1 a useful name' '/usr/bin/dscl . -create /Users/nixbld1 RealName Nix build user 1'
+ local 'expl=in order to give nixbld1 a useful name'
+ local 'cmd=/usr/bin/dscl . -create /Users/nixbld1 RealName Nix build user 1'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' '/usr/bin/dscl . -create /Users/nixbld1 RealName Nix build user 1'
    $ sudo /usr/bin/dscl . -create /Users/nixbld1 RealName Nix build user 1
+ echo ''

+ echo 'in order to give nixbld1 a useful name'
in order to give nixbld1 a useful name
+ echo ''

+ return 0
+ sudo /usr/bin/dscl . -create /Users/nixbld1 RealName 'Nix build user 1'
+ row '          RealName' 'Nix build user 1'
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          RealName' 'Nix build user 1'
[38;1m          RealName[0m:	Nix build user 1
++ dsclattr /Users/nixbld1 UserShell
++ /usr/bin/dscl . -read /Users/nixbld1
++ awk '/UserShell/ { print $2 }'
+ '[' /sbin/nologin = /sbin/nologin ']'
+ row '   Logins Disabled' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '   Logins Disabled' Yes
[38;1m   Logins Disabled[0m:	Yes
+ dseditgroup -o checkmember -m nixbld1 nixbld
+ row '  Member of nixbld' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '  Member of nixbld' Yes
[38;1m  Member of nixbld[0m:	Yes
++ dsclattr /Users/nixbld1 PrimaryGroupID
++ /usr/bin/dscl . -read /Users/nixbld1
++ awk '/PrimaryGroupID/ { print $2 }'
+ '[' 30000 = 30000 ']'
+ row '    PrimaryGroupID' 30000
+ printf '\033[38;1m%s\033[0m:\t%s\n' '    PrimaryGroupID' 30000
[38;1m    PrimaryGroupID[0m:	30000
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
+ create_build_user_for_core 2
+ local coreid
+ local username
+ local uid
+ coreid=2
++ nix_user_for_core 2
++ printf nixbld%d 2
+ username=nixbld2
++ nix_uid_for_core 2
++ echo 30002
+ uid=30002
+ dsclpath=/Users/nixbld2
+ task 'Setting up the build user nixbld2'
+ echo ''

+ ok '~~> Setting up the build user nixbld2'
+ _textout '\033[38;32m' '~~> Setting up the build user nixbld2'
+ echo -en '\033[38;32m'
[38;32m+ shift
+ '[' '~~> Setting up the build user nixbld2' = '' ']'
+ echo '~~> Setting up the build user nixbld2'
~~> Setting up the build user nixbld2
+ echo -en '\033[0m'
[0m+ /usr/bin/dscl . -read /Users/nixbld2
++ dsclattr /Users/nixbld2 UniqueID
++ /usr/bin/dscl . -read /Users/nixbld2
++ awk '/UniqueID/ { print $2 }'
+ actual_uid=30002
+ '[' 30002 -ne 30002 ']'
+ row '            Exists' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '            Exists' Yes
[38;1m            Exists[0m:	Yes
++ dsclattr /Users/nixbld2 IsHidden
++ /usr/bin/dscl . -read /Users/nixbld2
++ awk '/IsHidden/ { print $2 }'
+ '[' 1 = 1 ']'
+ row '          IsHidden' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          IsHidden' Yes
[38;1m          IsHidden[0m:	Yes
++ dsclattr /Users/nixbld2 NFSHomeDirectory
++ /usr/bin/dscl . -read /Users/nixbld2
++ awk '/NFSHomeDirectory/ { print $2 }'
+ '[' /var/empty = /var/empty ']'
+ row '          NFSHomeDirectory' /var/empty
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          NFSHomeDirectory' /var/empty
[38;1m          NFSHomeDirectory[0m:	/var/empty
++ dsclattr /Users/nixbld2 RealName
++ /usr/bin/dscl . -read /Users/nixbld2
++ awk '/RealName/ { print $2 }'
+ '[' '' = 'Nix build user 2' ']'
+ _sudo 'in order to give nixbld2 a useful name' /usr/bin/dscl . -create /Users/nixbld2 RealName 'Nix build user 2'
+ local 'expl=in order to give nixbld2 a useful name'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'in order to give nixbld2 a useful name' '/usr/bin/dscl . -create /Users/nixbld2 RealName Nix build user 2'
+ local 'expl=in order to give nixbld2 a useful name'
+ local 'cmd=/usr/bin/dscl . -create /Users/nixbld2 RealName Nix build user 2'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' '/usr/bin/dscl . -create /Users/nixbld2 RealName Nix build user 2'
    $ sudo /usr/bin/dscl . -create /Users/nixbld2 RealName Nix build user 2
+ echo ''

+ echo 'in order to give nixbld2 a useful name'
in order to give nixbld2 a useful name
+ echo ''

+ return 0
+ sudo /usr/bin/dscl . -create /Users/nixbld2 RealName 'Nix build user 2'
+ row '          RealName' 'Nix build user 2'
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          RealName' 'Nix build user 2'
[38;1m          RealName[0m:	Nix build user 2
++ dsclattr /Users/nixbld2 UserShell
++ /usr/bin/dscl . -read /Users/nixbld2
++ awk '/UserShell/ { print $2 }'
+ '[' /sbin/nologin = /sbin/nologin ']'
+ row '   Logins Disabled' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '   Logins Disabled' Yes
[38;1m   Logins Disabled[0m:	Yes
+ dseditgroup -o checkmember -m nixbld2 nixbld
+ row '  Member of nixbld' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '  Member of nixbld' Yes
[38;1m  Member of nixbld[0m:	Yes
++ dsclattr /Users/nixbld2 PrimaryGroupID
++ /usr/bin/dscl . -read /Users/nixbld2
++ awk '/PrimaryGroupID/ { print $2 }'
+ '[' 30000 = 30000 ']'
+ row '    PrimaryGroupID' 30000
+ printf '\033[38;1m%s\033[0m:\t%s\n' '    PrimaryGroupID' 30000
[38;1m    PrimaryGroupID[0m:	30000
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
+ create_build_user_for_core 3
+ local coreid
+ local username
+ local uid
+ coreid=3
++ nix_user_for_core 3
++ printf nixbld%d 3
+ username=nixbld3
++ nix_uid_for_core 3
++ echo 30003
+ uid=30003
+ dsclpath=/Users/nixbld3
+ task 'Setting up the build user nixbld3'
+ echo ''

+ ok '~~> Setting up the build user nixbld3'
+ _textout '\033[38;32m' '~~> Setting up the build user nixbld3'
+ echo -en '\033[38;32m'
[38;32m+ shift
+ '[' '~~> Setting up the build user nixbld3' = '' ']'
+ echo '~~> Setting up the build user nixbld3'
~~> Setting up the build user nixbld3
+ echo -en '\033[0m'
[0m+ /usr/bin/dscl . -read /Users/nixbld3
++ dsclattr /Users/nixbld3 UniqueID
++ /usr/bin/dscl . -read /Users/nixbld3
++ awk '/UniqueID/ { print $2 }'
+ actual_uid=30003
+ '[' 30003 -ne 30003 ']'
+ row '            Exists' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '            Exists' Yes
[38;1m            Exists[0m:	Yes
++ dsclattr /Users/nixbld3 IsHidden
++ /usr/bin/dscl . -read /Users/nixbld3
++ awk '/IsHidden/ { print $2 }'
+ '[' 1 = 1 ']'
+ row '          IsHidden' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          IsHidden' Yes
[38;1m          IsHidden[0m:	Yes
++ dsclattr /Users/nixbld3 NFSHomeDirectory
++ /usr/bin/dscl . -read /Users/nixbld3
++ awk '/NFSHomeDirectory/ { print $2 }'
+ '[' /var/empty = /var/empty ']'
+ row '          NFSHomeDirectory' /var/empty
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          NFSHomeDirectory' /var/empty
[38;1m          NFSHomeDirectory[0m:	/var/empty
++ dsclattr /Users/nixbld3 RealName
++ /usr/bin/dscl . -read /Users/nixbld3
++ awk '/RealName/ { print $2 }'
+ '[' '' = 'Nix build user 3' ']'
+ _sudo 'in order to give nixbld3 a useful name' /usr/bin/dscl . -create /Users/nixbld3 RealName 'Nix build user 3'
+ local 'expl=in order to give nixbld3 a useful name'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'in order to give nixbld3 a useful name' '/usr/bin/dscl . -create /Users/nixbld3 RealName Nix build user 3'
+ local 'expl=in order to give nixbld3 a useful name'
+ local 'cmd=/usr/bin/dscl . -create /Users/nixbld3 RealName Nix build user 3'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' '/usr/bin/dscl . -create /Users/nixbld3 RealName Nix build user 3'
    $ sudo /usr/bin/dscl . -create /Users/nixbld3 RealName Nix build user 3
+ echo ''

+ echo 'in order to give nixbld3 a useful name'
in order to give nixbld3 a useful name
+ echo ''

+ return 0
+ sudo /usr/bin/dscl . -create /Users/nixbld3 RealName 'Nix build user 3'
+ row '          RealName' 'Nix build user 3'
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          RealName' 'Nix build user 3'
[38;1m          RealName[0m:	Nix build user 3
++ dsclattr /Users/nixbld3 UserShell
++ /usr/bin/dscl . -read /Users/nixbld3
++ awk '/UserShell/ { print $2 }'
+ '[' /sbin/nologin = /sbin/nologin ']'
+ row '   Logins Disabled' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '   Logins Disabled' Yes
[38;1m   Logins Disabled[0m:	Yes
+ dseditgroup -o checkmember -m nixbld3 nixbld
+ row '  Member of nixbld' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '  Member of nixbld' Yes
[38;1m  Member of nixbld[0m:	Yes
++ dsclattr /Users/nixbld3 PrimaryGroupID
++ /usr/bin/dscl . -read /Users/nixbld3
++ awk '/PrimaryGroupID/ { print $2 }'
+ '[' 30000 = 30000 ']'
+ row '    PrimaryGroupID' 30000
+ printf '\033[38;1m%s\033[0m:\t%s\n' '    PrimaryGroupID' 30000
[38;1m    PrimaryGroupID[0m:	30000
+ for i in '$(seq 1 "$NIX_USER_COUNT")'
+ create_build_user_for_core 4
+ local coreid
+ local username
+ local uid
+ coreid=4
++ nix_user_for_core 4
++ printf nixbld%d 4
+ username=nixbld4
++ nix_uid_for_core 4
++ echo 30004
+ uid=30004
+ dsclpath=/Users/nixbld4
+ task 'Setting up the build user nixbld4'
+ echo ''

+ ok '~~> Setting up the build user nixbld4'
+ _textout '\033[38;32m' '~~> Setting up the build user nixbld4'
+ echo -en '\033[38;32m'
[38;32m+ shift
+ '[' '~~> Setting up the build user nixbld4' = '' ']'
+ echo '~~> Setting up the build user nixbld4'
~~> Setting up the build user nixbld4
+ echo -en '\033[0m'
[0m+ /usr/bin/dscl . -read /Users/nixbld4
++ dsclattr /Users/nixbld4 UniqueID
++ /usr/bin/dscl . -read /Users/nixbld4
++ awk '/UniqueID/ { print $2 }'
+ actual_uid=30004
+ '[' 30004 -ne 30004 ']'
+ row '            Exists' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '            Exists' Yes
[38;1m            Exists[0m:	Yes
++ dsclattr /Users/nixbld4 IsHidden
++ /usr/bin/dscl . -read /Users/nixbld4
++ awk '/IsHidden/ { print $2 }'
+ '[' 1 = 1 ']'
+ row '          IsHidden' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          IsHidden' Yes
[38;1m          IsHidden[0m:	Yes
++ dsclattr /Users/nixbld4 NFSHomeDirectory
++ /usr/bin/dscl . -read /Users/nixbld4
++ awk '/NFSHomeDirectory/ { print $2 }'
+ '[' /var/empty = /var/empty ']'
+ row '          NFSHomeDirectory' /var/empty
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          NFSHomeDirectory' /var/empty
[38;1m          NFSHomeDirectory[0m:	/var/empty
++ dsclattr /Users/nixbld4 RealName
++ /usr/bin/dscl . -read /Users/nixbld4
++ awk '/RealName/ { print $2 }'
+ '[' '' = 'Nix build user 4' ']'
+ _sudo 'in order to give nixbld4 a useful name' /usr/bin/dscl . -create /Users/nixbld4 RealName 'Nix build user 4'
+ local 'expl=in order to give nixbld4 a useful name'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'in order to give nixbld4 a useful name' '/usr/bin/dscl . -create /Users/nixbld4 RealName Nix build user 4'
+ local 'expl=in order to give nixbld4 a useful name'
+ local 'cmd=/usr/bin/dscl . -create /Users/nixbld4 RealName Nix build user 4'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' '/usr/bin/dscl . -create /Users/nixbld4 RealName Nix build user 4'
    $ sudo /usr/bin/dscl . -create /Users/nixbld4 RealName Nix build user 4
+ echo ''

+ echo 'in order to give nixbld4 a useful name'
in order to give nixbld4 a useful name
+ echo ''

+ return 0
+ sudo /usr/bin/dscl . -create /Users/nixbld4 RealName 'Nix build user 4'
+ row '          RealName' 'Nix build user 4'
+ printf '\033[38;1m%s\033[0m:\t%s\n' '          RealName' 'Nix build user 4'
[38;1m          RealName[0m:	Nix build user 4
++ dsclattr /Users/nixbld4 UserShell
++ /usr/bin/dscl . -read /Users/nixbld4
++ awk '/UserShell/ { print $2 }'
+ '[' /sbin/nologin = /sbin/nologin ']'
+ row '   Logins Disabled' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '   Logins Disabled' Yes
[38;1m   Logins Disabled[0m:	Yes
+ dseditgroup -o checkmember -m nixbld4 nixbld
+ row '  Member of nixbld' Yes
+ printf '\033[38;1m%s\033[0m:\t%s\n' '  Member of nixbld' Yes
[38;1m  Member of nixbld[0m:	Yes
++ dsclattr /Users/nixbld4 PrimaryGroupID
++ /usr/bin/dscl . -read /Users/nixbld4
++ awk '/PrimaryGroupID/ { print $2 }'
+ '[' 30000 = 30000 ']'
+ row '    PrimaryGroupID' 30000
+ printf '\033[38;1m%s\033[0m:\t%s\n' '    PrimaryGroupID' 30000
[38;1m    PrimaryGroupID[0m:	30000
+ create_directories
+ _sudo 'to make the basic directory structure of Nix (part 1)' mkdir -pv -m 0755 /nix /nix/var /nix/var/log /nix/var/log/nix /nix/var/log/nix/drvs /nix/var/nix /nix/var/nix/db /nix/var/nix/gcroots /nix/var/nix/profiles /nix/var/nix/temproots /nix/var/nix/userpool
+ local 'expl=to make the basic directory structure of Nix (part 1)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to make the basic directory structure of Nix (part 1)' 'mkdir -pv -m 0755 /nix /nix/var /nix/var/log /nix/var/log/nix /nix/var/log/nix/drvs /nix/var/nix /nix/var/nix/db /nix/var/nix/gcroots /nix/var/nix/profiles /nix/var/nix/temproots /nix/var/nix/userpool'
+ local 'expl=to make the basic directory structure of Nix (part 1)'
+ local 'cmd=mkdir -pv -m 0755 /nix /nix/var /nix/var/log /nix/var/log/nix /nix/var/log/nix/drvs /nix/var/nix /nix/var/nix/db /nix/var/nix/gcroots /nix/var/nix/profiles /nix/var/nix/temproots /nix/var/nix/userpool'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'mkdir -pv -m 0755 /nix /nix/var /nix/var/log /nix/var/log/nix /nix/var/log/nix/drvs /nix/var/nix /nix/var/nix/db /nix/var/nix/gcroots /nix/var/nix/profiles /nix/var/nix/temproots /nix/var/nix/userpool'
    $ sudo mkdir -pv -m 0755 /nix /nix/var /nix/var/log /nix/var/log/nix /nix/var/log/nix/drvs /nix/var/nix /nix/var/nix/db /nix/var/nix/gcroots /nix/var/nix/profiles /nix/var/nix/temproots /nix/var/nix/userpool
+ echo ''

+ echo 'to make the basic directory structure of Nix (part 1)'
to make the basic directory structure of Nix (part 1)
+ echo ''

+ return 0
+ sudo mkdir -pv -m 0755 /nix /nix/var /nix/var/log /nix/var/log/nix /nix/var/log/nix/drvs /nix/var/nix /nix/var/nix/db /nix/var/nix/gcroots /nix/var/nix/profiles /nix/var/nix/temproots /nix/var/nix/userpool
+ _sudo 'to make the basic directory structure of Nix (part 2)' mkdir -pv -m 1777 /nix/var/nix/gcroots/per-user /nix/var/nix/profiles/per-user
+ local 'expl=to make the basic directory structure of Nix (part 2)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to make the basic directory structure of Nix (part 2)' 'mkdir -pv -m 1777 /nix/var/nix/gcroots/per-user /nix/var/nix/profiles/per-user'
+ local 'expl=to make the basic directory structure of Nix (part 2)'
+ local 'cmd=mkdir -pv -m 1777 /nix/var/nix/gcroots/per-user /nix/var/nix/profiles/per-user'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'mkdir -pv -m 1777 /nix/var/nix/gcroots/per-user /nix/var/nix/profiles/per-user'
    $ sudo mkdir -pv -m 1777 /nix/var/nix/gcroots/per-user /nix/var/nix/profiles/per-user
+ echo ''

+ echo 'to make the basic directory structure of Nix (part 2)'
to make the basic directory structure of Nix (part 2)
+ echo ''

+ return 0
+ sudo mkdir -pv -m 1777 /nix/var/nix/gcroots/per-user /nix/var/nix/profiles/per-user
+ _sudo 'to make the basic directory structure of Nix (part 3)' mkdir -pv -m 1775 /nix/store
+ local 'expl=to make the basic directory structure of Nix (part 3)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to make the basic directory structure of Nix (part 3)' 'mkdir -pv -m 1775 /nix/store'
+ local 'expl=to make the basic directory structure of Nix (part 3)'
+ local 'cmd=mkdir -pv -m 1775 /nix/store'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'mkdir -pv -m 1775 /nix/store'
    $ sudo mkdir -pv -m 1775 /nix/store
+ echo ''

+ echo 'to make the basic directory structure of Nix (part 3)'
to make the basic directory structure of Nix (part 3)
+ echo ''

+ return 0
+ sudo mkdir -pv -m 1775 /nix/store
+ _sudo 'to make the basic directory structure of Nix (part 4)' chgrp nixbld /nix/store
+ local 'expl=to make the basic directory structure of Nix (part 4)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to make the basic directory structure of Nix (part 4)' 'chgrp nixbld /nix/store'
+ local 'expl=to make the basic directory structure of Nix (part 4)'
+ local 'cmd=chgrp nixbld /nix/store'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'chgrp nixbld /nix/store'
    $ sudo chgrp nixbld /nix/store
+ echo ''

+ echo 'to make the basic directory structure of Nix (part 4)'
to make the basic directory structure of Nix (part 4)
+ echo ''

+ return 0
+ sudo chgrp nixbld /nix/store
+ _sudo 'to set up the root user'\''s profile (part 1)' mkdir -pv -m 0755 /nix/var/nix/profiles/per-user/root
+ local 'expl=to set up the root user'\''s profile (part 1)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to set up the root user'\''s profile (part 1)' 'mkdir -pv -m 0755 /nix/var/nix/profiles/per-user/root'
+ local 'expl=to set up the root user'\''s profile (part 1)'
+ local 'cmd=mkdir -pv -m 0755 /nix/var/nix/profiles/per-user/root'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'mkdir -pv -m 0755 /nix/var/nix/profiles/per-user/root'
    $ sudo mkdir -pv -m 0755 /nix/var/nix/profiles/per-user/root
+ echo ''

+ echo 'to set up the root user'\''s profile (part 1)'
to set up the root user's profile (part 1)
+ echo ''

+ return 0
+ sudo mkdir -pv -m 0755 /nix/var/nix/profiles/per-user/root
+ _sudo 'to set up the root user'\''s profile (part 2)' mkdir -pv -m 0700 /var/root/.nix-defexpr
+ local 'expl=to set up the root user'\''s profile (part 2)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to set up the root user'\''s profile (part 2)' 'mkdir -pv -m 0700 /var/root/.nix-defexpr'
+ local 'expl=to set up the root user'\''s profile (part 2)'
+ local 'cmd=mkdir -pv -m 0700 /var/root/.nix-defexpr'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'mkdir -pv -m 0700 /var/root/.nix-defexpr'
    $ sudo mkdir -pv -m 0700 /var/root/.nix-defexpr
+ echo ''

+ echo 'to set up the root user'\''s profile (part 2)'
to set up the root user's profile (part 2)
+ echo ''

+ return 0
+ sudo mkdir -pv -m 0700 /var/root/.nix-defexpr
+ _sudo 'to place the default nix daemon configuration (part 1)' mkdir -pv -m 0555 /etc/nix
+ local 'expl=to place the default nix daemon configuration (part 1)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to place the default nix daemon configuration (part 1)' 'mkdir -pv -m 0555 /etc/nix'
+ local 'expl=to place the default nix daemon configuration (part 1)'
+ local 'cmd=mkdir -pv -m 0555 /etc/nix'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'mkdir -pv -m 0555 /etc/nix'
    $ sudo mkdir -pv -m 0555 /etc/nix
+ echo ''

+ echo 'to place the default nix daemon configuration (part 1)'
to place the default nix daemon configuration (part 1)
+ echo ''

+ return 0
+ sudo mkdir -pv -m 0555 /etc/nix
+ place_channel_configuration
+ echo 'https://nixos.org/channels/nixpkgs-unstable nixpkgs'
+ _sudo 'to set up the default system channel (part 1)' install -m 0664 /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM/.nix-channels /var/root/.nix-channels
+ local 'expl=to set up the default system channel (part 1)'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to set up the default system channel (part 1)' 'install -m 0664 /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM/.nix-channels /var/root/.nix-channels'
+ local 'expl=to set up the default system channel (part 1)'
+ local 'cmd=install -m 0664 /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM/.nix-channels /var/root/.nix-channels'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'install -m 0664 /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM/.nix-channels /var/root/.nix-channels'
    $ sudo install -m 0664 /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM/.nix-channels /var/root/.nix-channels
+ echo ''

+ echo 'to set up the default system channel (part 1)'
to set up the default system channel (part 1)
+ echo ''

+ return 0
+ sudo install -m 0664 /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM/.nix-channels /var/root/.nix-channels
+ install_from_extracted_nix
+ cd .
++ pwd
+ _sudo 'to copy the basic Nix files to the new store at /nix/store' rsync -rlpt /Users/mel/hejmo/elsx/nix-1.11.16-x86_64-darwin/store/ /nix/store/
+ local 'expl=to copy the basic Nix files to the new store at /nix/store'
+ shift
+ headless
+ '[' no = yes ']'
+ return 1
+ __sudo 'to copy the basic Nix files to the new store at /nix/store' 'rsync -rlpt /Users/mel/hejmo/elsx/nix-1.11.16-x86_64-darwin/store/ /nix/store/'
+ local 'expl=to copy the basic Nix files to the new store at /nix/store'
+ local 'cmd=rsync -rlpt /Users/mel/hejmo/elsx/nix-1.11.16-x86_64-darwin/store/ /nix/store/'
+ shift
+ header 'sudo execution'
+ follow=---------------------------------------------------------
++ echo '---- sudo execution ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- sudo execution ------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- sudo execution ------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- sudo execution ------------------------------------------------------------' = '' ']'
+ echo '---- sudo execution ------------------------------------------------------------'
---- sudo execution ------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ echo 'I am executing:'
I am executing:
+ echo ''

+ printf '    $ sudo %s\n' 'rsync -rlpt /Users/mel/hejmo/elsx/nix-1.11.16-x86_64-darwin/store/ /nix/store/'
    $ sudo rsync -rlpt /Users/mel/hejmo/elsx/nix-1.11.16-x86_64-darwin/store/ /nix/store/
+ echo ''

+ echo 'to copy the basic Nix files to the new store at /nix/store'
to copy the basic Nix files to the new store at /nix/store
+ echo ''

+ return 0
+ sudo rsync -rlpt /Users/mel/hejmo/elsx/nix-1.11.16-x86_64-darwin/store/ /nix/store/
+ '[' -d /nix/store/hwpp7kia2f0in5ns2hiw41q38k30jpj2-nix-1.11.16 ']'
+ failure
+ header 'oh no!'
+ follow=---------------------------------------------------------
++ echo '---- oh no! ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- oh no! --------------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- oh no! --------------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- oh no! --------------------------------------------------------------------' = '' ']'
+ echo '---- oh no! --------------------------------------------------------------------'
---- oh no! --------------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ _textout '\033[38;31m'
+ echo -en '\033[38;31m'
[38;31m+ shift
+ '[' '' = '' ']'
+ cat
Something went wrong, and I didn't find Nix installed at
/nix/store/hwpp7kia2f0in5ns2hiw41q38k30jpj2-nix-1.11.16.
+ echo -en '\033[0m'
[0m+ echo ''

++ contactme
++ echo 'We'\''d love to help if you need it.'
++ echo ''
++ echo 'If you can, open an issue at https://github.com/nixos/nix/issues'
++ echo ''
++ echo 'Or feel free to contact the team,'
++ echo ' - on IRC #nixos on irc.freenode.net'
++ echo ' - on twitter @nixos_org'
+ _textout '\033[38;31m' 'We'\''d love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org'
+ echo -en '\033[38;31m'
[38;31m+ shift
+ '[' 'We'\''d love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org' = '' ']'
+ echo 'We'\''d love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org'
We'd love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org
+ echo -en '\033[0m'
[0m+ trap finish_cleanup EXIT
+ exit 1
+ finish_cleanup
+ rm -rf /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM
+ finish_fail
+ finish_cleanup
+ rm -rf /var/folders/2n/3zm2xqg962n1xk3rv2qk28bw0000gp/T/tmp.XXXXXXXXXX.CFoDCmfM
+ failure
+ header 'oh no!'
+ follow=---------------------------------------------------------
++ echo '---- oh no! ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------'
++ head -c 80
+ header='---- oh no! --------------------------------------------------------------------'
+ echo ''

+ _textout '\033[38;34m' '---- oh no! --------------------------------------------------------------------'
+ echo -en '\033[38;34m'
[38;34m+ shift
+ '[' '---- oh no! --------------------------------------------------------------------' = '' ']'
+ echo '---- oh no! --------------------------------------------------------------------'
---- oh no! --------------------------------------------------------------------
+ echo -en '\033[0m'
[0m+ _textout '\033[38;31m'
+ echo -en '\033[38;31m'
[38;31m+ shift
+ '[' '' = '' ']'
+ cat
Jeeze, something went wrong. If you can take all the output and open
an issue, we'd love to fix the problem so nobody else has this issue.

:(
+ echo -en '\033[0m'
[0m+ echo ''

++ contactme
++ echo 'We'\''d love to help if you need it.'
++ echo ''
++ echo 'If you can, open an issue at https://github.com/nixos/nix/issues'
++ echo ''
++ echo 'Or feel free to contact the team,'
++ echo ' - on IRC #nixos on irc.freenode.net'
++ echo ' - on twitter @nixos_org'
+ _textout '\033[38;31m' 'We'\''d love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org'
+ echo -en '\033[38;31m'
[38;31m+ shift
+ '[' 'We'\''d love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org' = '' ']'
+ echo 'We'\''d love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org'
We'd love to help if you need it.

If you can, open an issue at https://github.com/nixos/nix/issues

Or feel free to contact the team,
 - on IRC #nixos on irc.freenode.net
 - on twitter @nixos_org
+ echo -en '\033[0m'
[0m+ trap finish_cleanup EXIT
+ exit 1
```
