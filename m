From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Sat, 03 Nov 2018 12:26:26 +0000
Message-ID: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo @Ericson2314 @vcunat @scalavision 

## Issue description
Running singularity with .simg container requires some privilege to operate /dev/loop*. Ordinary users do not have these privileges.

Running on sandbox (i.e., directory) will succeed because it doesn't rely on /dev/loop*


### Steps to reproduce
1. pull any image:
```
singularity pull shub://vsoch/hello-world
```
and succeeded.
2. launch as an ordinary user, it says that I'm not permitted to create /dev/loop8.
Then run as root, it succeeded.

3. To check if adding the current non-root user to the ```disk``` group (which owns /dev/loop*) works, I added current user to the ```disk``` group:
```
$> groups 
users wheel disk audio networkmanager libvirtd vboxusers docker
```
Then launch the singularity again, and still failed. This time it complained that 
```
ERROR  : Failed to set loop flags on loop device: Operation not permitted
ABORT  : Retval = 255
```
4. I also tried to add a security.wrapper item in the configure.nex to create a wrapper with setuid flag to the ${pkgs.singularity}/out/bin/singularity. But this does not make it work.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$> nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1023.06fb0253afa (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(astrojhgu): `"nixos-18.09.1023.06fb0253afa"`
 - channels(root): `"nixos-18.09.1023.06fb0253afa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Debug information
Following are the output of singularity if called with --debug argument:
```
singularity --debug shell vsoch-hello-world-master-latest.simg                                                                         ✔  10049  20:21:54 
Enabling debugging
Ending argument loop
Singularity version: 2.6.0-dist
Exec'ing: /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/libexec/singularity/cli/shell.exec
Evaluating args: 'vsoch-hello-world-master-latest.simg'
VERBOSE [U=1000,P=6647]    message_init()                            Set messagelevel to: 5
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Initialize configuration file: /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc/singularity/singularity.conf
DEBUG   [U=1000,P=6647]    singularity_config_parse()                Starting parse of configuration file /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc/singularity/singularity.conf
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key allow setuid = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key max loop devices = '256'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key allow pid ns = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key config passwd = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key config group = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key config resolv_conf = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount proc = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount sys = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount dev = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount devpts = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount home = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount tmp = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount hostfs = 'no'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key bind path = '/etc/localtime'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key bind path = '/etc/hosts'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key user bind control = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key enable overlay = 'try'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key mount slave = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key sessiondir max size = '16'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key allow container squashfs = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key allow container extfs = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key allow container dir = 'yes'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key memory fs type = 'tmpfs'
VERBOSE [U=1000,P=6647]    singularity_config_parse()                Got config key always use nv = 'no  '
DEBUG   [U=1000,P=6647]    singularity_config_parse()                Finished parsing configuration file '/nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc/singularity/singularity.conf'
DEBUG   [U=1000,P=6647]    singularity_config_get_value_impl()       Returning configuration value always use nv='no  '
VERBOSE [U=1000,P=6644]    message_init()                            Set messagelevel to: 5
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Initialize configuration file: /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc/singularity/singularity.conf
DEBUG   [U=1000,P=6644]    singularity_config_parse()                Starting parse of configuration file /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc/singularity/singularity.conf
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key allow setuid = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key max loop devices = '256'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key allow pid ns = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key config passwd = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key config group = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key config resolv_conf = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount proc = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount sys = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount dev = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount devpts = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount home = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount tmp = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount hostfs = 'no'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key bind path = '/etc/localtime'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key bind path = '/etc/hosts'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key user bind control = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key enable overlay = 'try'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key mount slave = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key sessiondir max size = '16'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key allow container squashfs = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key allow container extfs = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key allow container dir = 'yes'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key memory fs type = 'tmpfs'
VERBOSE [U=1000,P=6644]    singularity_config_parse()                Got config key always use nv = 'no  '
DEBUG   [U=1000,P=6644]    singularity_config_parse()                Finished parsing configuration file '/nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc/singularity/singularity.conf'
VERBOSE [U=1000,P=6644]    singularity_registry_init()               Initializing Singularity Registry
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'COMMAND' = 'shell'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(COMMAND, shell) = 0
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'SYSCONFDIR' = '/nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(sysconfdir, /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/etc) = 0
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'VERSION' = '2.6.0-dist'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(version, 2.6.0-dist) = 0
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'IMAGE' = 'vsoch-hello-world-master-latest.simg'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(IMAGE, vsoch-hello-world-master-latest.simg) = 0
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'MESSAGELEVEL' = '5'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(MESSAGELEVEL, 5) = 0
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'BINDIR' = '/nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/bin'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(bindir, /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/bin) = 0
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'LOCALSTATEDIR' = '/var'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(localstatedir, /var) = 0
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'LIBEXECDIR' = '/nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/libexec'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(libexecdir, /nix/store/9n63fgmj0dhz1c3ayagqbv8qwblm97il-singularity-2.6.0/libexec) = 0
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'HOME'
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'TARGET_UID'
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'TARGET_GID'
DEBUG   [U=1000,P=6644]    singularity_priv_init()                   Initializing user info
DEBUG   [U=1000,P=6644]    singularity_priv_init()                   Set the calling user's username to: astrojhgu
DEBUG   [U=1000,P=6644]    singularity_priv_init()                   Marking uinfo structure as ready
DEBUG   [U=1000,P=6644]    singularity_priv_init()                   Obtaining home directory
VERBOSE [U=1000,P=6644]    singularity_priv_init()                   Set home (via getpwuid()) to: /home/astrojhgu
VERBOSE [U=1000,P=6644]    singularity_suid_init()                   Running NON-SUID program workflow
DEBUG   [U=1000,P=6644]    singularity_suid_init()                   Checking program has appropriate permissions
VERBOSE [U=1000,P=6644]    singularity_priv_userns()                 Invoking the user namespace
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Called singularity_config_get_bool(allow user ns, yes)
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       No configuration entry found for 'allow user ns'; returning default value 'yes'
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Return singularity_config_get_bool(allow user ns, yes) = 1
DEBUG   [U=1000,P=6644]    singularity_priv_userns()                 Attempting to virtualize the USER namespace
DEBUG   [U=65534,P=6644]   singularity_priv_userns()                 Enabled user namespaces
DEBUG   [U=65534,P=6644]   singularity_priv_userns()                 Setting setgroups to: 'deny'
DEBUG   [U=65534,P=6644]   singularity_priv_userns()                 Updating setgroups: /proc/6644/setgroups
DEBUG   [U=65534,P=6644]   singularity_priv_userns()                 Setting GID map to: '100 100 1'
DEBUG   [U=65534,P=6644]   singularity_priv_userns()                 Updating the parent gid_map: /proc/6644/gid_map
DEBUG   [U=65534,P=6644]   singularity_priv_userns()                 Setting UID map to: '1000 1000 1'
DEBUG   [U=65534,P=6644]   singularity_priv_userns()                 Updating the parent uid_map: /proc/6644/uid_map
DEBUG   [U=1000,P=6644]    singularity_priv_userns()                 Returning singularity_priv_init(void)
DEBUG   [U=1000,P=6644]    singularity_priv_drop()                   Not dropping privileges, user namespace enabled
DEBUG   [U=1000,P=6644]    singularity_config_get_value_multi_impl() No configuration entry found for 'autofs bug path'; returning default value ''
VERBOSE [U=1000,P=6644]    singularity_runtime_autofs()              No autofs bug path in configuration, skipping
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'DAEMON_START'
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'DAEMON_JOIN'
DEBUG   [U=1000,P=6644]    singularity_daemon_init()                 Not joining a daemon, daemon join not set
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'WRITABLE'
VERBOSE [U=1000,P=6644]    main()                                    Instantiating read only container image object
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning value from registry: 'IMAGE' = 'vsoch-hello-world-master-latest.simg'
DEBUG   [U=1000,P=6644]    singularity_image_init()                  Calling image_init for each file system module
DEBUG   [U=1000,P=6644]    singularity_image_dir_init()              Opening file descriptor to directory: /home/astrojhgu/temp/vsoch-hello-world-master-latest.simg
DEBUG   [U=1000,P=6644]    singularity_image_dir_init()              This is not a directory based image
DEBUG   [U=1000,P=6644]    singularity_image_squashfs_init()         Checking if writable image requested
DEBUG   [U=1000,P=6644]    singularity_image_squashfs_init()         Opening file descriptor to image: /home/astrojhgu/temp/vsoch-hello-world-master-latest.simg
VERBOSE [U=1000,P=6644]    singularity_image_squashfs_init()         Checking that file pointer is a Singularity image
DEBUG   [U=1000,P=6644]    singularity_image_squashfs_init()         Checking for magic in the top of the file
VERBOSE [U=1000,P=6644]    singularity_image_squashfs_init()         File is a valid SquashFS image
DEBUG   [U=1000,P=6644]    singularity_image_init()                  got image_init type for squashfs
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Called singularity_config_get_bool(allow container squashfs, yes)
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       Returning configuration value allow container squashfs='yes'
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Return singularity_config_get_bool(allow container squashfs, yes) = 1
DEBUG   [U=1000,P=6644]    singularity_suid_enabled()                Executable is not root owned
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'DAEMON_JOIN'
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'CLEANUPDIR'
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'CLEANUPD_FD' = '-1'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(CLEANUPD_FD, -1) = 0
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'DAEMON_JOIN'
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'NOSESSIONCLEANUP'
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'NOCLEANUP'
DEBUG   [U=1000,P=6644]    singularity_cleanupd()                    Not running a cleanup thread, no 'SINGULARITY_CLEANUPDIR' defined
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'DAEMON_JOIN'
DEBUG   [U=1000,P=6644]    singularity_runtime_ns()                  Calling: _singularity_runtime_ns_ipc()
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Called singularity_config_get_bool(allow ipc ns, yes)
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       No configuration entry found for 'allow ipc ns'; returning default value 'yes'
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Return singularity_config_get_bool(allow ipc ns, yes) = 1
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'UNSHARE_IPC'
VERBOSE [U=1000,P=6644]    singularity_runtime_ns_ipc()              Not virtualizing IPC namespace on user request
DEBUG   [U=1000,P=6644]    singularity_runtime_ns()                  Calling: _singularity_runtime_ns_pid()
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Called singularity_config_get_bool(allow pid ns, yes)
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       Returning configuration value allow pid ns='yes'
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Return singularity_config_get_bool(allow pid ns, yes) = 1
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'UNSHARE_PID'
VERBOSE [U=1000,P=6644]    singularity_runtime_ns_pid()              Not virtualizing PID namespace on user request
DEBUG   [U=1000,P=6644]    singularity_runtime_ns()                  Calling: _singularity_runtime_ns_net()
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'UNSHARE_NET'
VERBOSE [U=1000,P=6644]    singularity_runtime_ns_net()              Not virtualizing network namespace on user request
DEBUG   [U=1000,P=6644]    singularity_runtime_ns()                  Calling: _singularity_runtime_ns_mnt()
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Called singularity_config_get_bool(mount slave, yes)
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       Returning configuration value mount slave='yes'
DEBUG   [U=1000,P=6644]    singularity_config_get_bool_char_impl()   Return singularity_config_get_bool(mount slave, yes) = 1
DEBUG   [U=1000,P=6644]    singularity_priv_escalate()               Not escalating privileges, user namespace enabled
DEBUG   [U=1000,P=6644]    singularity_runtime_ns_mnt()              Virtualizing FS namespace
DEBUG   [U=1000,P=6644]    singularity_runtime_ns_mnt()              Virtualizing mount namespace
DEBUG   [U=1000,P=6644]    singularity_priv_drop()                   Not dropping privileges, user namespace enabled
DEBUG   [U=1000,P=6644]    singularity_runtime_ns_mnt()              Making mounts slave
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       Returning configuration value memory fs type='tmpfs'
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'DAEMON_JOIN'
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Setting sessiondir
VERBOSE [U=1000,P=6644]    singularity_sessiondir()                  Using session directory: /var/singularity/mnt/session
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Checking for session directory: /var/singularity/mnt/session
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Obtaining the default sessiondir size
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       Returning configuration value sessiondir max size='16'
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Converted sessiondir size to: 16
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Creating the sessiondir size mount option length
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Got size length of: 9
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Creating the sessiondir size mount option string
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Checking to make sure the string was allocated correctly
DEBUG   [U=1000,P=6644]    singularity_sessiondir()                  Mounting sessiondir tmpfs: /var/singularity/mnt/session
VERBOSE [U=1000,P=6644]    singularity_registry_set()                Adding value to registry: 'SESSIONDIR' = '/var/singularity/mnt/session'
DEBUG   [U=1000,P=6644]    singularity_registry_set()                Returning singularity_registry_set(SESSIONDIR, /var/singularity/mnt/session) = 0
DEBUG   [U=1000,P=6644]    singularity_registry_get()                Returning NULL on 'DAEMON_JOIN'
DEBUG   [U=1000,P=6644]    singularity_image_mount()                 Figuring out which mount module to use...
DEBUG   [U=1000,P=6644]    singularity_image_mount()                 Calling squashfs_mount
DEBUG   [U=1000,P=6644]    singularity_config_get_value_impl()       Returning configuration value max loop devices='256'
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Entered singularity_image_bind()
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Converting max_loop_devs_string to int: '256'
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Converted max_loop_devs_string to int: '256' -> 256
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Checking if this image has been properly opened
DEBUG   [U=1000,P=6644]    singularity_priv_escalate()               Not escalating privileges, user namespace enabled
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Finding next available loop device...
DEBUG   [U=1000,P=6644]    singularity_priv_drop()                   Not dropping privileges, user namespace enabled
VERBOSE [U=1000,P=6644]    singularity_image_bind()                  Found available loop device: /dev/loop0
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Setting LO_FLAGS_AUTOCLEAR
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Using image offset: 31
DEBUG   [U=1000,P=6644]    singularity_priv_escalate()               Not escalating privileges, user namespace enabled
DEBUG   [U=1000,P=6644]    singularity_image_bind()                  Setting loop device flags
ERROR   [U=1000,P=6644]    singularity_image_bind()                  Failed to set loop flags on loop device: Operation not permitted
ABORT   [U=1000,P=6644]    singularity_image_bind()                  Retval = 255
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49683
