From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce4 logout not working
Date: Wed, 18 May 2016 21:08:20 +0000
Message-ID: <15474.c220158662@nixpkgs.nixlore.dev>
In-Reply-To: <15474@nixpkgs.nixlore.dev>
References: <15474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15474#issuecomment-220158662
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, still true with:
16.09.git.f8177f7M (Flounder)
```
systemd[1]: [/nix/store/q5pq4afqsy8sywr88w35vy154rr5rhz5-rtkit-0.11/etc/systemd/system/rtkit-daemon.service:32] Unknown lvalue 'ControlGroup' in section 'Service'

```
File contents:
```
# You should have received a copy of the GNU General Public License
# along with RealtimeKit. If not, see <http://www.gnu.org/licenses/>.

[Unit]
Description=RealtimeKit Scheduling Policy Service

[Service]
ExecStart=/nix/store/q5pq4afqsy8sywr88w35vy154rr5rhz5-rtkit-0.11/libexec/rtkit-daemon
Type=dbus
BusName=org.freedesktop.RealtimeKit1
NotifyAccess=main
CapabilityBoundingSet=CAP_SYS_NICE CAP_DAC_READ_SEARCH CAP_SYS_PTRACE CAP_SYS_CHROOT CAP_SETGID CAP_SETUID
PrivateTmp=yes
PrivateNetwork=yes

# Work around the fact that the Linux currently doesn't assign any RT
# budget to CPU control groups that have none configured explicitly
ControlGroup=cpu:/

[Install]
WantedBy=graphical.target
```
Hmm looks like that's some leftover from 2013: https://www.freedesktop.org/wiki/Software/systemd/MyServiceCantGetRealtime/
or something else.

My current systemd:
```
$ /nix/store/f9f515zyr3k2ppnx4msjxzg3l9slja4g-systemd-229/lib/systemd/systemd --version
systemd 229
+PAM +AUDIT -SELINUX +IMA +APPARMOR -SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD -IDN
```
---

Contents of `~/.xfce4-session.verbose-log`:
``` cpp
TRACE[xfsm-startup.c:700] xfsm_startup_autostart_xdg(): TryExec set and xfsm_check_valid_exec failed, skipping
TRACE[xfsm-manager.c:823] xfsm_manager_signal_startup_done(): Manager finished startup, entering IDLE mode now

TRACE[xfsm-manager.c:303] xfsm_manager_set_state(): 
state is now XFSM_MANAGER_IDLE
TRACE[xfsm-manager.c:1130] xfsm_manager_save_yourself_global(): enteringTRACE[xfsm-manager.c:303] xfsm_manager_set_state(): 
state is now XFSM_MANAGER_SHUTDOWN
```
A sane logout would look like this(from my host):
``` cpp
[  199182] TRACE[xfsm-manager.c:1130] xfsm_manager_save_yourself_global(): entering[  199183] TRACE[xfsm-manager.c:303] xfsm_manager_set_state(): 
state is now XFSM_MANAGER_SHUTDOWN
[  199183] TRACE[sm-layer.c:304] sm_save_yourself_done(): Client Id = 290e5417f-18c0-4040-a64a-dd32f2d741ed, received SAVE YOURSELF DONE [Success = True]

[  199183] TRACE[xfsm-manager.c:1295] xfsm_manager_save_yourself_done(): entering[  199183] TRACE[sm-layer.c:304] sm_save_yourself_done(): Client Id = 2e425eb2a-7f69-4b67-8587-09e5c42cbc2b, received SAVE YOURSELF DONE [Success = True]

[  199183] TRACE[xfsm-manager.c:1295] xfsm_manager_save_yourself_done(): entering[  199183] TRACE[sm-layer.c:304] sm_save_yourself_done(): Client Id = 2940a7756-2e85-45eb-84b4-2d617624da8b, received SAVE YOURSELF DONE [Success = True]

[  199183] TRACE[xfsm-manager.c:1295] xfsm_manager_save_yourself_done(): entering[  199183] TRACE[sm-layer.c:304] sm_save_yourself_done(): Client Id = 21242381b-9649-4c40-955c-afa51bb5c5f8, received SAVE YOURSELF DONE [Success = True]

[  199183] TRACE[xfsm-manager.c:1295] xfsm_manager_save_yourself_done(): entering[  199183] TRACE[sm-layer.c:232] sm_interact_request(): Client Id = 2bf98da5a-79f4-4f80-9d85-6ec33a782820, received INTERACT REQUEST [Dialog type = Normal]

[  199184] TRACE[sm-layer.c:246] sm_interact_done(): Client Id = 2bf98da5a-79f4-4f80-9d85-6ec33a782820, received INTERACT DONE [Cancel shutdown = False]

[  199184] TRACE[sm-layer.c:304] sm_save_yourself_done(): Client Id = 2fc8acefa-01f6-48d5-8921-853f90ce7595, received SAVE YOURSELF DONE [Success = True]

[  199184] TRACE[xfsm-manager.c:1295] xfsm_manager_save_yourself_done(): entering[  199184] TRACE[sm-layer.c:290] sm_save_yourself_phase2_request(): Client Id = 2bf98da5a-79f4-4f80-9d85-6ec33a782820, received SAVE YOURSELF PHASE2 REQUEST

[  199184] TRACE[xfsm-manager.c:1271] xfsm_manager_save_yourself_phase2(): entering[  199184] TRACE[sm-layer.c:304] sm_save_yourself_done(): Client Id = 2f8e4a142-58b2-450e-a919-288d4f4458b4, received SAVE YOURSELF DONE [Success = True]

[  199184] TRACE[xfsm-manager.c:1295] xfsm_manager_save_yourself_done(): entering[  199184] TRACE[xfsm-manager.c:1554] xfsm_manager_maybe_enter_phase2(): Client Id = 2bf98da5a-79f4-4f80-9d85-6ec33a782820 enters SAVE YOURSELF PHASE2.

[  199184] TRACE[xfsm-properties.c:629] xfsm_properties_set_from_smprop(): -> Set strv (DiscardCommand)
[  199184] TRACE[sm-layer.c:304] sm_save_yourself_done(): Client Id = 2bf98da5a-79f4-4f80-9d85-6ec33a782820, received SAVE YOURSELF DONE [Success = True]

[  199184] TRACE[xfsm-manager.c:1295] xfsm_manager_save_yourself_done(): entering[  199184] TRACE[xfsm-manager.c:1573] xfsm_manager_complete_saveyourself(): Manager finished SAVE YOURSELF, session data will be stored now.

[  199184] TRACE[xfsm-manager.c:1459] xfsm_manager_perform_shutdown(): entering[  199184] TRACE[xfsm-manager.c:303] xfsm_manager_set_state(): 
state is now XFSM_MANAGER_SHUTDOWNPHASE2
[  199184] TRACE[xfsm-properties.c:555] xfsm_properties_set_uchar(): -> Set uchar (RestartStyleHint, 0)
[  199184] TRACE[xfsm-properties.c:555] xfsm_properties_set_uchar(): -> Set uchar (RestartStyleHint, 0)
[  199184] TRACE[xfsm-properties.c:555] xfsm_properties_set_uchar(): -> Set uchar (RestartStyleHint, 0)
[  199184] TRACE[xfsm-properties.c:555] xfsm_properties_set_uchar(): -> Set uchar (RestartStyleHint, 0)

```
