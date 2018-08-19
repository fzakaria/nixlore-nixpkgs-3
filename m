From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mlton: refactor and adds mlton20180207Binary mlton20180207 mltonHEAD
Date: Sun, 19 Aug 2018 10:28:13 +0000
Message-ID: <44386.c414118208@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386#issuecomment-414118208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44386&attempt_id=b41cad25-d978-4ab2-88cc-eab388e40414)

Attempted: mlton, mltonHEAD

Partial log (click to expand)
```
rm -f libmlton.a
ar rc libmlton.a util.o platform.o platform/.o gc.o basis/Real/IEEEReal-consts.o basis/Real/Real-consts.o basis/Real/gdtoa.o basis/Real/Math.o basis/Real/Real.o basis/Real/strtor.o basis/Real/IEEEReal.o basis/Net/Net.o basis/Net/NetProtDB.o basis/Net/NetHostDB-consts.o basis/Net/Socket/INetSock.o basis/Net/Socket/select.o basis/Net/Socket/Socket-consts.o basis/Net/Socket/GenericSock.o basis/Net/Socket/INetSock-consts.o basis/Net/Socket/Socket.o basis/Net/Socket/UnixSock.o basis/Net/NetServDB.o basis/Net/NetHostDB.o basis/coerce.o basis/Word/Word.o basis/Stdio.o basis/IntInf/int-inf.o basis/cpointer.o basis/Posix/Error-consts.o basis/Posix/SysDB/Group.o basis/Posix/SysDB/Passwd.o basis/Posix/Signal.o basis/Posix/Signal-consts.o basis/Posix/ProcEnv/ProcEnv.o basis/Posix/ProcEnv/isatty.o basis/Posix/ProcEnv/getenv.o basis/Posix/ProcEnv/sysconf.o basis/Posix/ProcEnv/getlogin.o basis/Posix/ProcEnv/getgroups.o basis/Posix/ProcEnv/sysconf-consts.o basis/Posix/ProcEnv/Uname.o basis/Posix/ProcEnv/setgroups.o basis/Posix/ProcEnv/ttyname.o basis/Posix/ProcEnv/setenv.o basis/Posix/ProcEnv/Times.o basis/Posix/ProcEnv/environ.o basis/Posix/Process/execp.o basis/Posix/Process/exit.o basis/Posix/Process/pause.o basis/Posix/Process/fork.o basis/Posix/Process/exitStatus.o basis/Posix/Process/system.o basis/Posix/Process/ifSignaled.o basis/Posix/Process/waitpid.o basis/Posix/Process/exece.o basis/Posix/Process/kill.o basis/Posix/Process/waitpid-consts.o basis/Posix/Process/ifExited.o basis/Posix/Process/nanosleep.o basis/Posix/Process/stopSig.o basis/Posix/Process/ifStopped.o basis/Posix/Process/termSig.o basis/Posix/Process/alarm.o basis/Posix/Process/sleep.o basis/Posix/Error.o basis/Posix/IO/dup2.o basis/Posix/IO/read.o basis/Posix/IO/pipe.o basis/Posix/IO/fsync.o basis/Posix/IO/fcntl-consts.o basis/Posix/IO/close.o basis/Posix/IO/FLock.o basis/Posix/IO/FLock-consts.o basis/Posix/IO/lseek.o basis/Posix/IO/lseek-consts.o basis/Posix/IO/fcntl3.o basis/Posix/IO/dup.o basis/Posix/IO/write.o basis/Posix/IO/fcntl2.o basis/Posix/TTY-consts.o basis/Posix/FileSys/Stat.o basis/Posix/FileSys/fpathconf.o basis/Posix/FileSys/FileSys-consts.o basis/Posix/FileSys/pathconf.o basis/Posix/FileSys/Dirstream.o basis/Posix/FileSys/rmdir.o basis/Posix/FileSys/symlink.o basis/Posix/FileSys/getcwd.o basis/Posix/FileSys/rename.o basis/Posix/FileSys/unlink.o basis/Posix/FileSys/chmod.o basis/Posix/FileSys/truncate.o basis/Posix/FileSys/open3.o basis/Posix/FileSys/chown.o basis/Posix/FileSys/mkdir.o basis/Posix/FileSys/mkfifo.o basis/Posix/FileSys/chdir.o basis/Posix/FileSys/Utimbuf.o basis/Posix/FileSys/ST.o basis/Posix/FileSys/readlink.o basis/Posix/FileSys/umask.o basis/Posix/FileSys/fchdir.o basis/Posix/FileSys/fchmod.o basis/Posix/FileSys/access.o basis/Posix/FileSys/fchown.o basis/Posix/FileSys/open2.o basis/Posix/FileSys/link.o basis/Posix/FileSys/ftruncate.o basis/Posix/TTY.o basis/System/CommandLine.o basis/System/Time.o basis/System/Date.o basis/System/OS/IO/poll.o basis/System/OS/IO/poll-consts.o basis/MLton/Syslog/Syslog.o basis/MLton/Syslog/Syslog-consts.o basis/MLton/Rlimit/rlimit.o basis/MLton/Rlimit/rlimit-consts.o basis/MLton/Process/spawne.o basis/MLton/Process/spawnp.o basis/MLton/Rusage/rusage.o basis/MLton/bug.o basis/MLton/Itimer/itimer-consts.o basis/MLton/Itimer/set.o
ar: platform/.o: No such file or directory
make[2]: *** [Makefile:383: libmlton.a] Error 1
make[2]: Leaving directory '/build/source/runtime'
make[1]: *** [Makefile:293: runtime] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:101: all] Error 2
builder for '/nix/store/p0g9nrr0cmvy5r3ncpxqn6v12q9cnx16-mlton-HEAD.drv' failed with exit code 2
error: build of '/nix/store/jfql5gl9x2gk0nr0bpbqd6dfz98wij5r-mlton-20180207.drv', '/nix/store/p0g9nrr0cmvy5r3ncpxqn6v12q9cnx16-mlton-HEAD.drv' failed
```
