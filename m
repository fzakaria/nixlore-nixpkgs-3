From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nettle: impurity due to its host system detection in configure
Date: Mon, 16 Jun 2014 09:13:32 +0000
Message-ID: <2964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2964
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am showing from line 4619 to 4729 in `configure` in nettle source code.  It looks like detecting whether the host system has `/usr/lib64` or  `/usr/lib32`. On my system (RHEL6), by this detection, nettle lib is installed on `(nettle nix store)/lib64`, and hence `pkg-config` is not detecting nettle. (finally causing build failure of `gnutls`). To make a patch for this configure is a rather intrusive task, so I would like to know some consensus.

Being related, isn't it better to add package's `lib64` to `PKG_CONFIG_PATH`? What is the current strategy if a package's default tries to install library in `lib64`?
```
# Figure out ABI. Currently, configurable only by setting CFLAGS.
ABI=standard

case "$host_cpu" in
  x86_64 | amd64)

cat confdefs.h - <<_ACEOF >conftest.$ac_ext
/* end confdefs.h.  */

#if defined(__x86_64__) || defined(__arch64__)
#error 64-bit x86
#endif

int
main ()
{

  ;
  return 0;
}
_ACEOF
if ac_fn_c_try_compile "$LINENO"; then :

      ABI=32

else

      ABI=64

fi
rm -f core conftest.err conftest.$ac_objext conftest.$ac_ext
    ;;
  *sparc*)
    cat confdefs.h - <<_ACEOF >conftest.$ac_ext
/* end confdefs.h.  */

#if defined(__sparcv9) || defined(__arch64__)
#error 64-bit sparc
#endif

int
main ()
{

  ;
  return 0;
}
_ACEOF
if ac_fn_c_try_compile "$LINENO"; then :

      ABI=32

else

      ABI=64

fi
rm -f core conftest.err conftest.$ac_objext conftest.$ac_ext
    ;;
esac

if test "x$ABI" != xstandard ; then
  { $as_echo "$as_me:${as_lineno-$LINENO}: Compiler uses $ABI-bit ABI. To change, set CC." >&5
$as_echo "$as_me: Compiler uses $ABI-bit ABI. To change, set CC." >&6;}
  if test "$libdir" = '${exec_prefix}/lib' ; then
    # Try setting a better default
    case "$host_cpu:$host_os:$ABI" in
      *:solaris*:32|*:sunos*:32)
    libdir='${exec_prefix}/lib'
    ;;
      *:solaris*:64|*:sunos*:64)
    libdir='${exec_prefix}/lib/64'
    ;;
      # Linux conventions are a mess... According to the Linux File
      # Hierarchy Standard, all architectures except IA64 puts 32-bit
      # libraries in lib, and 64-bit in lib64. Some distributions,
      # e.g., Fedora and Gentoo, adhere to this standard, while at
      # least Debian has decided to put 64-bit libraries in lib and
      #32-bit libraries in lib32.

      # We try to figure out the convention, except if we're cross
      # compiling. We use lib${ABI} if /usr/lib${ABI} exists and
      # appears to not be a symlink to a different name.
      *:linux*:32|*:linux*:64)
    if test "$cross_compiling" = yes ; then
          { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: Cross compiling for linux. Can't guess if libraries go in lib${ABI} or lib." >&5
$as_echo "$as_me: WARNING: Cross compiling for linux. Can't guess if libraries go in lib${ABI} or lib." >&2;};  else
      # The dash builtin pwd tries to be "helpful" and remember
      # symlink names. Use -P option, and hope it's portable enough.
      test -d /usr/lib${ABI} \
        && (cd /usr/lib${ABI} && pwd -P | grep >/dev/null "/lib${ABI}"'$') \
        && libdir='${exec_prefix}/'"lib${ABI}"
    fi
    ;;
      # On freebsd, it seems 32-bit libraries are in lib32,
      # and 64-bit in lib. Don't know about "kfreebsd", does
      # it follow the Linux fhs conventions?
      *:freebsd*:32)
    libdir='${exec_prefix}/lib32'
    ;;
      *:freebsd*:64)
    libdir='${exec_prefix}/lib'
    ;;
      *)
        { $as_echo "$as_me:${as_lineno-$LINENO}: WARNING: Don't know where to install $ABI-bit libraries on this system." >&5
$as_echo "$as_me: WARNING: Don't know where to install $ABI-bit libraries on this system." >&2;};
    esac
    { $as_echo "$as_me:${as_lineno-$LINENO}: Libraries to be installed in $libdir." >&5
$as_echo "$as_me: Libraries to be installed in $libdir." >&6;}
  fi
fi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2964
