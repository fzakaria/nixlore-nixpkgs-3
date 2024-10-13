From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Benchmark NixOS configurations against CIS guidelines
Date: Sun, 13 Oct 2024 16:38:03 +0000
Message-ID: <11790.c2409044074@nixpkgs.nixlore.dev>
In-Reply-To: <11790@nixpkgs.nixlore.dev>
References: <11790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11790#issuecomment-2409044074
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./linux-bench --noremediations
```

```
[INFO] 1 Initial Setup
[INFO] 1.1 Filesystem Configuration
[WARN] 1.1.1 Disable unused filesystems
[FAIL] 1.1.1.1.a Ensure mounting of cramfs filesystems is disabled
[PASS] 1.1.1.1.b Ensure mounting of cramfs filesystems is disabled
[FAIL] 1.1.1.2.a Ensure mounting of freevxfs filesystems is disabled
[PASS] 1.1.1.2.b Ensure mounting of freevxfs filesystems is disabled
[FAIL] 1.1.1.3.a Ensure mounting of jffs2 filesystems is disabled
[PASS] 1.1.1.3.b Ensure mounting of jffs2 filesystems is disabled
[FAIL] 1.1.1.4.a Ensure mounting of hfs filesystems is disabled
[PASS] 1.1.1.4.b Ensure mounting of hfs filesystems is disabled
[FAIL] 1.1.1.5.a Ensure mounting of hfsplus filesystems is disabled
[PASS] 1.1.1.5.b Ensure mounting of hfsplus filesystems is disabled
[WARN] 1.1.1.6.a Ensure mounting of squashfs filesystems is disabled
[WARN] 1.1.1.6.b Ensure mounting of squashfs filesystems is disabled
[FAIL] 1.1.1.7.a Ensure mounting of udf filesystems is disabled
[PASS] 1.1.1.7.b Ensure mounting of udf filesystems is disabled
[WARN] 1.1.1.8.a Ensure mounting of FAT filesystems is disabled
[WARN] 1.1.1.8.b Ensure mounting of FAT filesystems is disabled
[WARN] 1.1.1.8.c Ensure mounting of FAT filesystems is disabled
[FAIL] 1.1.2.a Ensure /tmp is configured
[FAIL] 1.1.2.b Ensure /tmp is configured
[PASS] 1.1.3 Ensure nodev option set on /tmp partition
[PASS] 1.1.4 Ensure nosuid option set on /tmp partition
[PASS] 1.1.5 Ensure noexec option set on /tmp partition
[FAIL] 1.1.6 Ensure separate partition exists for /var
[FAIL] 1.1.7 Ensure separate partition exists for /var/tmp
[PASS] 1.1.8 Ensure nodev option set on /var/tmp partition
[PASS] 1.1.9 Ensure nosuid option set on /var/tmp partition
[PASS] 1.1.10 Ensure noexec option set on /var/tmp partition
[FAIL] 1.1.11 Ensure separate partition exists for /var/log
[FAIL] 1.1.12 Ensure separate partition exists for /var/log/audit
[FAIL] 1.1.13 Ensure separate partition exists for /home
[PASS] 1.1.14 Ensure nodev option set on /home partition
[PASS] 1.1.15 Ensure nodev option set on /dev/shm partition
[PASS] 1.1.16 Ensure nosuid option set on /dev/shm partition
[FAIL] 1.1.17 Ensure noexec option set on /dev/shm partition
[WARN] 1.1.18 Ensure nodev option set on removable media partitions
[WARN] 1.1.19 Ensure nosuid option set on removable media partitions
[WARN] 1.1.20 Ensure noexec option set on removable media partitions
[PASS] 1.1.21 Ensure sticky bit is set on all world-writable directories
[WARN] 1.1.22 Disable Automounting
[FAIL] 1.1.23.a Disable USB Storage
[PASS] 1.1.23.b Disable USB Storage
[INFO] 1.2 Configure Software Updates
[WARN] 1.2.1 Ensure package manager repositories are configured
[WARN] 1.2.2 Ensure GPG keys are configured
[INFO] 1.3 Filesystem Integrity Checking
[WARN] 1.3.1 Ensure AIDE is installed
[FAIL] 1.3.2.a Ensure filesystem integrity is regularly checked
[FAIL] 1.3.2.b Ensure filesystem integrity is regularly checked
[INFO] 1.4 Secure Boot Settings
[FAIL] 1.4.1 Ensure permissions on bootloader config are configured
[FAIL] 1.4.2 Ensure bootloader password is set
[FAIL] 1.4.3 Ensure authentication required for single user mode
[WARN] 1.4.4 Ensure interactive boot is not enabled
[INFO] 1.5 Additional Process Hardening
[FAIL] 1.5.1.a Ensure core dumps are restricted
[FAIL] 1.5.1.b Ensure core dumps are restricted
[FAIL] 1.5.1.c Ensure core dumps are restricted
[FAIL] 1.5.1.d Ensure core dumps are restricted
[PASS] 1.5.2 Ensure XD/NX support is enabled
[PASS] 1.5.3.a Ensure address space layout randomization (ASLR) is enabled
[FAIL] 1.5.3.b Ensure address space layout randomization (ASLR) is enabled
[WARN] 1.5.4 Ensure prelink is disabled
[INFO] 1.6 Mandatory Access Control
[INFO] 1.6.1 Ensure Mandatory Access Control Software is Installed
[WARN] 1.6.1.1 Ensure SELinux or AppArmor are installed
[INFO] 1.6.2 Configure SELinux
[WARN] 1.6.2.1 Ensure SELinux is not disabled in bootloader configuration
[WARN] 1.6.2.2.a Ensure the SELinux state is enforcing
[WARN] 1.6.2.2.b Ensure the SELinux state is enforcing
[WARN] 1.6.2.3.a Ensure SELinux policy is configured
[WARN] 1.6.2.3.b Ensure SELinux policy is configured
[WARN] 1.6.2.4 Ensure SETroubleshoot is not installed
[WARN] 1.6.2.5 Ensure the MCS Translation Service (mcstrans) is not installed
[PASS] 1.6.2.6 Ensure no unconfined daemons exist
[INFO] 1.6.3 Configure AppArmor
[WARN] 1.6.3.1 Ensure AppArmor is not disabled in bootloader configuration
[WARN] 1.6.3.2 Ensure all AppArmor Profiles are enforcing
[INFO] 1.7 Warning Banners
[INFO] 1.7.1 Command Line Warning Banners
[WARN] 1.7.1.1.a Ensure message of the day is configured properly
[FAIL] 1.7.1.1.b Ensure message of the day is configured properly
[WARN] 1.7.1.2.a Ensure local login warning banner is configured properly
[FAIL] 1.7.1.2.b Ensure local login warning banner is configured properly
[WARN] 1.7.1.3.a Ensure remote login warning banner is configured properly
[FAIL] 1.7.1.3.b Ensure remote login warning banner is configured properly
[FAIL] 1.7.1.4 Ensure permissions on /etc/motd are configured
[FAIL] 1.7.1.5 Ensure permissions on /etc/issue are configured
[FAIL] 1.7.1.6 Ensure permissions on /etc/issue.net are configured
[FAIL] 1.7.2 Ensure GDM login banner is configured
[INFO] 1.8 Ensure updates, patches, and additional security software are installed
[INFO] 2 Services
[INFO] 2.1 inetd Services
[PASS] 2.1.1.a Ensure chargen services are not enabled
[FAIL] 2.1.1.b Ensure chargen services are not enabled
[PASS] 2.1.2.a Ensure daytime services are not enabled
[FAIL] 2.1.2.b Ensure daytime services are not enabled
[PASS] 2.1.3.a Ensure discard services are not enabled
[FAIL] 2.1.3.b Ensure discard services are not enabled
[PASS] 2.1.4.a Ensure echo services are not enabled
[FAIL] 2.1.4.b Ensure echo services are not enabled
[PASS] 2.1.5.a Ensure time services are not enabled
[FAIL] 2.1.5.b Ensure time services are not enabled
[FAIL] 2.1.6.a Ensure rsh server is not enabled
[FAIL] 2.1.6.b Ensure rsh server is not enabled
[FAIL] 2.1.7.a Ensure talk server is not enabled
[FAIL] 2.1.7.b Ensure talk server is not enabled
[PASS] 2.1.8.a Ensure telnet server is not enabled
[FAIL] 2.1.8.b Ensure telnet server is not enabled
[PASS] 2.1.9.a Ensure tftp server is not enabled
[FAIL] 2.1.9.b Ensure tftp server is not enabled
[WARN] 2.1.10 Ensure xinetd service is not enabled
[INFO] 2.2 Special Purpose Services
[INFO] 2.2.1 Time Synchronization
[WARN] 2.2.1.1.a Ensure time synchronization is in use
[WARN] 2.2.1.1.b Ensure time synchronization is in use
[FAIL] 2.2.1.2.a Ensure ntp is configured
[WARN] 2.2.1.2.b Ensure ntp is configured
[WARN] 2.2.1.2.c Ensure ntp is configured
[WARN] 2.2.1.2.d Ensure ntp is configured
[FAIL] 2.2.1.2.e Ensure ntp is configured
[WARN] 2.2.1.3.a Ensure chrony is configured
[WARN] 2.2.1.3.b Ensure chrony is configured
[PASS] 2.2.1.4.a Ensure systemd-timesyncd is configured
[WARN] 2.2.1.4.b Ensure systemd-timesyncd is configured
[WARN] 2.2.2 Ensure X Window System is not installed
[WARN] 2.2.3 Ensure Avahi service is not enabled
[WARN] 2.2.4 Ensure cups service is not enabled
[WARN] 2.2.5 Ensure DHCP service is not enabled
[WARN] 2.2.6 Ensure LDAP service is not enabled
[WARN] 2.2.7.a Ensure NFS and RPC are not enabled
[WARN] 2.2.7.b Ensure NFS and RPC are not enabled
[WARN] 2.2.8 Ensure DNS service is not enabled
[WARN] 2.2.9 Ensure FTP service is not enabled
[WARN] 2.2.10 Ensure HTTP service is not enabled
[WARN] 2.2.11 Ensure IMAP and POP3 service are not enabled
[WARN] 2.2.12 Ensure Samba is not enabled
[WARN] 2.2.13 Ensure HTTP Proxy Server is not enabled
[WARN] 2.2.14 Ensure SNMP Server is not enabled
[PASS] 2.2.15 Ensure mail transfer agent is configured for local-only mode
[WARN] 2.2.16 Ensure rsync service is not enabled
[WARN] 2.2.17 Ensure NIS Server is not enabled
[INFO] 2.3 Service Clients
[WARN] 2.3.1 Ensure NIS Client is not installed
[WARN] 2.3.2 Ensure rsh client is not installed
[WARN] 2.3.3 Ensure talk client is not installed
[WARN] 2.3.4 Ensure telnet client is not installed
[WARN] 2.3.5 Ensure LDAP client is not installed
[INFO] 3 Network Configuration
[INFO] 3.1 Network Parameters (Host Only)etwork Parameters (Host Only)
[PASS] 3.1.1.a Ensure IP forwarding is disabled
[FAIL] 3.1.1.b Ensure IP forwarding is disabled
[PASS] 3.1.1.c Ensure IP forwarding is disabled
[FAIL] 3.1.1.d Ensure IP forwarding is disabled
[PASS] 3.1.2.a Ensure packet redirect sending is disabled
[PASS] 3.1.2.b Ensure packet redirect sending is disabled
[FAIL] 3.1.2.c Ensure packet redirect sending is disabled
[FAIL] 3.1.2.d Ensure packet redirect sending is disabled
[INFO] 3.2 Network Parameters (Host and Router)
[PASS] 3.2.1.a Ensure source routed packets are not accepted
[PASS] 3.2.1.b Ensure source routed packets are not accepted
[FAIL] 3.2.1.c Ensure source routed packets are not accepted
[FAIL] 3.2.1.d Ensure source routed packets are not accepted
[PASS] 3.2.1.e Ensure packet redirect sending is disabled
[PASS] 3.2.1.f Ensure packet redirect sending is disabled
[FAIL] 3.2.1.g Ensure packet redirect sending is disabled
[FAIL] 3.2.1.h Ensure packet redirect sending is disabled
[PASS] 3.2.2.a Ensure ICMP redirects are not accepted
[PASS] 3.2.2.b Ensure ICMP redirects are not accepted
[FAIL] 3.2.2.c Ensure ICMP redirects are not accepted
[FAIL] 3.2.2.d Ensure ICMP redirects are not accepted
[PASS] 3.2.2.e Ensure ICMP redirects are not accepted
[PASS] 3.2.2.f Ensure ICMP redirects are not accepted
[FAIL] 3.2.2.g Ensure ICMP redirects are not accepted
[FAIL] 3.2.2.h Ensure ICMP redirects are not accepted
[PASS] 3.2.3.a Ensure secure ICMP redirects are not accepted
[PASS] 3.2.3.b Ensure secure ICMP redirects are not accepted
[FAIL] 3.2.3.c Ensure secure ICMP redirects are not accepted
[FAIL] 3.2.3.d Ensure secure ICMP redirects are not accepted
[PASS] 3.2.4.a Ensure suspicious packets are logged
[PASS] 3.2.4.b Ensure suspicious packets are logged
[FAIL] 3.2.4.c Ensure suspicious packets are logged
[FAIL] 3.2.4.d Ensure suspicious packets are logged
[PASS] 3.2.5.a Ensure broadcast ICMP requests are ignored
[FAIL] 3.2.5.b Ensure broadcast ICMP requests are ignored
[PASS] 3.2.6.a Ensure bogus ICMP responses are ignored
[FAIL] 3.2.6.b Ensure bogus ICMP responses are ignored
[PASS] 3.2.7.a Ensure Reverse Path Filtering is enabled
[PASS] 3.2.7.b Ensure Reverse Path Filtering is enabled
[FAIL] 3.2.7.c Ensure Reverse Path Filtering is enabled
[FAIL] 3.2.7.d Ensure Reverse Path Filtering is enabled
[PASS] 3.2.8.a Ensure TCP SYN Cookies is enabled
[FAIL] 3.2.8.b Ensure TCP SYN Cookies is enabled
[PASS] 3.2.9.a Ensure IPv6 router advertisements are not accepted
[PASS] 3.2.9.b Ensure IPv6 router advertisements are not accepted
[FAIL] 3.2.9.c Ensure IPv6 router advertisements are not accepted
[FAIL] 3.2.9.d Ensure IPv6 router advertisements are not accepted
[INFO] 3.3 TCP Wrappers
[WARN] 3.3.1 Ensure TCP Wrappers is installed
[WARN] 3.3.2 Ensure /etc/hosts.allow is configured
[WARN] 3.3.3 Ensure /etc/hosts.deny is configured
[FAIL] 3.3.4 Ensure permissions on /etc/hosts.allow are configured
[FAIL] 3.3.5 Ensure permissions on /etc/hosts.deny are configured
[INFO] 3.4 Uncommon Network Protocols
[FAIL] 3.4.1.a Ensure DCCP is disabled
[PASS] 3.4.1.b Ensure DCCP is disabled
[FAIL] 3.4.2.a Ensure SCTP is disabled
[PASS] 3.4.2.b Ensure SCTP is disabled
[FAIL] 3.4.3.a Ensure RDS is disabled
[PASS] 3.4.3.b Ensure RDS is disabled
[FAIL] 3.4.4.a Ensure TIPC is disabled
[PASS] 3.4.4.b Ensure TIPC is disabled
[INFO] 3.5 Firewall Configuration
[INFO] 3.5.1 Configure IPv6 ip6tables
[FAIL] 3.5.1.1 Ensure IPv6 default deny firewall policy
[WARN] 3.5.1.2.a Ensure IPv6 loopback traffic is configured
[WARN] 3.5.1.2.b Ensure IPv6 loopback traffic is configured
[WARN] 3.5.1.3 Ensure IPv6 outbound and established connections are configured
[WARN] 3.5.1.4.a Ensure IPv6 firewall rules exist for all open ports
[WARN] 3.5.1.4.b Ensure IPv6 firewall rules exist for all open ports
[INFO] 3.5.2 Configure IPv4 iptables
[FAIL] 3.5.2.1 Ensure default deny firewall policy
[WARN] 3.5.2.2.a Ensure loopback traffic is configured
[WARN] 3.5.2.2.b Ensure loopback traffic is configured
[WARN] 3.5.2.3 Ensure outbound and established connections are configured
[WARN] 3.5.2.4.a Ensure firewall rules exist for all open ports
[WARN] 3.5.2.4.b Ensure firewall rules exist for all open ports
[WARN] 3.5.3 Ensure iptables is installed
[INFO] 3.6 Ensure wireless interfaces are disabled (Not Scored)
[WARN] 3.6.a Ensure wireless interfaces are disabled
[WARN] 3.6.b Ensure wireless interfaces are disabled
[INFO] 3.7 Ensure wireless interfaces are disabled (Not Scored)
[WARN] 3.7 Disable IPv6
[INFO] 4 Logging and Auditing
[INFO] 4.1 Configure System Accounting (auditd)
[INFO] 4.1.1 Configure Data Retention
[WARN] 4.1.1.1 Ensure audit log storage size is configured
[FAIL] 4.1.1.2.a Ensure system is disabled when audit logs are full
[FAIL] 4.1.1.2.b Ensure system is disabled when audit logs are full
[FAIL] 4.1.1.2.c Ensure system is disabled when audit logs are full
[FAIL] 4.1.1.3 Ensure audit logs are not automatically deleted
[WARN] 4.1.2 Ensure auditd service is enabled
[WARN] 4.1.3 Ensure auditd service is enabled
[FAIL] 4.1.4 Ensure auditing for processes that start prior to auditd is enabled
[FAIL] 4.1.5.a Ensure events that modify date and time information are collected
[FAIL] 4.1.5.b Ensure events that modify date and time information are collected
[FAIL] 4.1.6.a Ensure events that modify user/group information are collected
[FAIL] 4.1.6.b Ensure events that modify user/group information are collected
[FAIL] 4.1.7.a Ensure events that modify the system's network environment are collected
[FAIL] 4.1.7.b Ensure events that modify the system's network environment are collected
[WARN] 4.1.8.a Ensure events that modify the system's Mandatory Access Controls are collected
[WARN] 4.1.8.b Ensure events that modify the system's Mandatory Access Controls are collected
[FAIL] 4.1.9.a Ensure login and logout events are collected
[FAIL] 4.1.9.b Ensure login and logout events are collected
[FAIL] 4.1.10.a Ensure session initiation information is collected
[FAIL] 4.1.10.b Ensure session initiation information is collected
[FAIL] 4.1.11.a Ensure discretionary access control permission modification events are collected
[FAIL] 4.1.11.b Ensure discretionary access control permission modification events are collected
[FAIL] 4.1.12.a Ensure unsuccessful unauthorized file access attempts are collected
[FAIL] 4.1.12.b Ensure unsuccessful unauthorized file access attempts are collected
[WARN] 4.1.13 Ensure use of privileged commands is collected
[FAIL] 4.1.14.a Ensure successful file system mounts are collected
[FAIL] 4.1.14.b Ensure successful file system mounts are collected
[FAIL] 4.1.15.a Ensure file deletion events by users are collected
[FAIL] 4.1.15.b Ensure file deletion events by users are collected
[FAIL] 4.1.16.a Ensure changes to system administration scope (sudoers) is collected
[FAIL] 4.1.16.b Ensure changes to system administration scope (sudoers) is collected
[FAIL] 4.1.17.a Ensure system administrator actions (sudolog) are collected
[FAIL] 4.1.17.b Ensure system administrator actions (sudolog) are collected
[FAIL] 4.1.18.a Ensure kernel module loading and unloading is collected
[FAIL] 4.1.18.b Ensure kernel module loading and unloading is collected
[FAIL] 4.1.19 Ensure the audit configuration is immutable
[INFO] 4.2 Configure Logging
[INFO] 4.2.1 Configure rsyslog
[WARN] 4.2.1.1 Ensure rsyslog is installed
[WARN] 4.2.1.2 Ensure rsyslog Service is enabled
[WARN] 4.2.1.3 Ensure logging is configured
[FAIL] 4.2.1.4 Ensure rsyslog default file permissions configured
[WARN] 4.2.1.5 Ensure rsyslog is configured to send logs to a remote log host
[WARN] 4.2.1.6.a Ensure remote rsyslog messages are only accepted on designated log hosts.
[WARN] 4.2.1.6.b Ensure remote rsyslog messages are only accepted on designated log hosts.
[INFO] 4.2.2 Configure journald
[FAIL] 4.2.2.1 Ensure journald is configured to send logs to rsyslog
[FAIL] 4.2.2.2 Ensure journald is configured to compress large log files (Scored)
[PASS] 4.2.2.3 Ensure journald is configured to write logfiles to persistent disk
[WARN] 4.2.3 Ensure permissions on all logfiles are configured
[WARN] 4.3 Ensure logrotate is configured
[INFO] 5 Access, Authentication and Authorization
[INFO] 5.1 Configure cron
[WARN] 5.1.1 Ensure cron daemon is enabled
[FAIL] 5.1.2 Ensure permissions on /etc/crontab are configured
[FAIL] 5.1.3 Ensure permissions on /etc/cron.hourly are configured
[FAIL] 5.1.4 Ensure permissions on /etc/cron.daily are configured
[FAIL] 5.1.5 Ensure permissions on /etc/cron.weekly are configured
[FAIL] 5.1.6 Ensure permissions on /etc/cron.monthly are configured
[FAIL] 5.1.7 Ensure permissions on /etc/cron.d are configured
[FAIL] 5.1.8.a Ensure at/cron is restricted to authorized users
[FAIL] 5.1.8.b Ensure at/cron is restricted to authorized users
[FAIL] 5.1.8.c Ensure at/cron is restricted to authorized users
[FAIL] 5.1.8.d Ensure at/cron is restricted to authorized users
[INFO] 5.2 SSH Server Configuration
[FAIL] 5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured
[PASS] 5.2.2 Ensure permissions on SSH private host key files are configured
[FAIL] 5.2.3 Ensure permissions on SSH public host key files are configured
[PASS] 5.2.4 Ensure SSH Protocol is set to 2
[PASS] 5.2.5 Ensure SSH LogLevel is set to INFO
[PASS] 5.2.6 Ensure SSH X11 forwarding is disabled
[FAIL] 5.2.7 Ensure SSH MaxAuthTries is set to 4 or less
[FAIL] 5.2.8 Ensure SSH IgnoreRhosts is enabled
[FAIL] 5.2.9 Ensure SSH HostbasedAuthentication is disabled
[FAIL] 5.2.10 Ensure SSH root login is disabled
[FAIL] 5.2.11 Ensure SSH PermitEmptyPasswords is disabled
[FAIL] 5.2.12 Ensure SSH PermitUserEnvironment is disabled
[PASS] 5.2.13 Ensure only approved MAC algorithms are used
[PASS] 5.2.14 Ensure only strong MAC algorithms are used
[PASS] 5.2.15 Ensure only strong Key Exchange algorithms are used
[FAIL] 5.2.16.a Ensure SSH Idle Timeout Interval is configured
[FAIL] 5.2.16.b Ensure SSH Idle Timeout Interval is configured
[FAIL] 5.2.17 Ensure SSH LoginGraceTime is set to one minute or less
[FAIL] 5.2.18 Ensure SSH access is limited
[FAIL] 5.2.19 Ensure SSH warning banner is configured
[FAIL] 5.2.20 Ensure SSH PAM is enabled
[FAIL] 5.2.21 Ensure SSH AllowTcpForwarding is disabled
[FAIL] 5.2.22 Ensure SSH MaxStartups is configured
[FAIL] 5.2.23 Ensure SSH MaxSessions is set to 4 or less
[INFO] 5.3 Configure PAM
[FAIL] 5.3.1 Ensure password creation requirements are configured
[WARN] 5.3.2 Ensure lockout for failed password attempts is configured
[WARN] 5.3.3 Ensure password reuse is limited
[WARN] 5.3.4 Ensure password hashing algorithm is SHA-512
[INFO] 5.4 User Accounts and Environment
[INFO] 5.4.1 Set Shadow Password Suite Parameters
[FAIL] 5.4.1.1.a Ensure password expiration is 365 days or less
[WARN] 5.4.1.1.b Ensure password expiration is 365 days or less
[FAIL] 5.4.1.2.a Ensure minimum days between password changes is 7 or more
[WARN] 5.4.1.2.b Ensure minimum days between password changes is 7 or more
[FAIL] 5.4.1.3.a Ensure password expiration warning days is 7 or more
[WARN] 5.4.1.3.b Ensure password expiration warning days is 7 or more
[PASS] 5.4.1.4.a Ensure inactive password lock is 30 days or less
[WARN] 5.4.1.4.b Ensure inactive password lock is 30 days or less
[FAIL] 5.4.1.5 Ensure all users last password change date is in the past
[PASS] 5.4.2.a Ensure system accounts are non-login
[FAIL] 5.4.2.b Ensure system accounts are non-login
[PASS] 5.4.3 Ensure default group for the root account is GID 0
[WARN] 5.4.4.a Ensure default user umask is 027 or more restrictive
[FAIL] 5.4.4.b Ensure default user umask is 027 or more restrictive
[WARN] 5.4.5.a Ensure default user shell timeout is 900 seconds or less
[FAIL] 5.4.5.b Ensure default user shell timeout is 900 seconds or less
[INFO] 5.5 Set Shadow Password Suite Parameters
[WARN] 5.5 Ensure root login is restricted to system console
[FAIL] 5.6.a Ensure access to the su command is restricted
[WARN] 5.6.b Ensure access to the su command is restricted
[INFO] 6 System Maintenance
[INFO] 6.1 System File Permissions
[WARN] 6.1.1 Audit system file permissions
[PASS] 6.1.2 Ensure permissions on /etc/passwd are configured
[PASS] 6.1.3 Ensure permissions on /etc/shadow are configured
[PASS] 6.1.4 Ensure permissions on /etc/group are configured
[FAIL] 6.1.5 Ensure permissions on /etc/gshadow are configured
[FAIL] 6.1.6 Ensure permissions on /etc/passwd- are configured
[FAIL] 6.1.7 Ensure permissions on /etc/shadow- are configured
[FAIL] 6.1.8 Ensure permissions on /etc/group- are configured
[FAIL] 6.1.9 Ensure permissions on /etc/gshadow- are configured
[FAIL] 6.1.10.a Ensure no world writable files exist
[WARN] 6.1.10.b Ensure no world writable files exist
[FAIL] 6.1.11.a Ensure no unowned files or directories exist
[WARN] 6.1.11.b Ensure no unowned files or directories exist
[FAIL] 6.1.12.a Ensure no ungrouped files or directories exist
[WARN] 6.1.12.b Ensure no ungrouped files or directories exist
[WARN] 6.1.13.a Audit SUID executables
[WARN] 6.1.13.b Audit SUID executables
[WARN] 6.1.14.a Audit SGID executables
[WARN] 6.1.14.b Audit SGID executables
[INFO] 6.2 User and Group Settings
[FAIL] 6.2.1 Ensure password fields are not empty
[FAIL] 6.2.2 Ensure no legacy "+" entries exist in /etc/passwd
[FAIL] 6.2.3 Ensure no legacy "+" entries exist in /etc/shadow
[FAIL] 6.2.4 Ensure no legacy "+" entries exist in /etc/group
[PASS] 6.2.5 Ensure root is the only UID 0 account
[FAIL] 6.2.6 Ensure root PATH Integrity
[PASS] 6.2.7 Ensure all users' home directories exist
[PASS] 6.2.8 Ensure users' home directories permissions are 750 or more restrictive
[PASS] 6.2.9 Ensure users own their home directories
[PASS] 6.2.10 Ensure users' dot files are not group or world writable
[PASS] 6.2.11 Ensure no users have .forward files
[PASS] 6.2.12 Ensure no users have .netrc files
[PASS] 6.2.13 Ensure users' .netrc Files are not group or world accessible
[PASS] 6.2.14 Ensure no users have .rhosts files
[PASS] 6.2.15 Ensure all groups in /etc/passwd exist in /etc/group
[PASS] 6.2.16 Ensure no duplicate UIDs exist
[PASS] 6.2.17 Ensure no duplicate GIDs exist
[PASS] 6.2.18 Ensure no duplicate user names exist
[PASS] 6.2.19 Ensure no duplicate group names exist
[PASS] 6.2.20.a Ensure shadow group is empty
[PASS] 6.2.20.b Ensure shadow group is empty

== Summary ==
86 checks PASS
158 checks FAIL
109 checks WARN
0 checks INFO
```

The test definitions are in: https://github.com/aquasecurity/linux-bench/blob/main/cfg/2.0.0/definitions.yaml
