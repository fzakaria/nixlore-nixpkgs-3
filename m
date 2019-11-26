From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.34.1 -> 3.34.2
Date: Tue, 26 Nov 2019 13:49:46 +0000
Message-ID: <74221.c558636697@nixpkgs.nixlore.dev>
In-Reply-To: <74221@nixpkgs.nixlore.dev>
References: <74221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74221#issuecomment-558636697
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and run Evolution and Geary, seems to work except non-deterministic Geary test, but that would not be caused by this:

```
1/5 desktop-file-validate                   OK       0.01 s
2/5 desktop-file-validate                   OK       0.01 s
# random seed: R02S9a454d828aefdf72645cd9754b0f757c
/build/geary-3.34.1/build/desktop/org.gnome.Geary.appdata.xml: OK
1..225
# Start of engine tests
# Start of Geary.AccountInformationTest tests
ok 1 /engine/Geary.AccountInformationTest/test_save_sent_defaults
ok 2 /engine/Geary.AccountInformationTest/test_sender_mailboxes
ok 3 /engine/Geary.AccountInformationTest/test_service_label
# End of Geary.AccountInformationTest tests
# Start of Geary.AttachmentTest tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
ok 4 /engine/Geary.AttachmentTest/get_safe_file_name_with_content_name
ok 5 /engine/Geary.AttachmentTest/get_safe_file_name_with_bad_content_name
ok 6 /engine/Geary.AttachmentTest/get_safe_file_name_with_bad_file_name
ok 7 /engine/Geary.AttachmentTest/get_safe_file_name_with_alt_file_name
ok 8 /engine/Geary.AttachmentTest/get_safe_file_name_with_no_content_name
ok 9 /engine/Geary.AttachmentTest/get_safe_file_name_with_no_content_name_or_id
ok 10 /engine/Geary.AttachmentTest/get_safe_file_name_with_default_content_type
ok 11 /engine/Geary.AttachmentTest/get_safe_file_name_with_default_content_type_bad_file_name
ok 12 /engine/Geary.AttachmentTest/get_safe_file_name_with_unknown_content_type
# End of Geary.AttachmentTest tests
# Start of Geary.ContactHarvesterImplTest tests
ok 13 /engine/Geary.ContactHarvesterImplTest/whitelisted_folder_type
ok 14 /engine/Geary.ContactHarvesterImplTest/blacklisted_folder_type
ok 15 /engine/Geary.ContactHarvesterImplTest/seen_priority
ok 16 /engine/Geary.ContactHarvesterImplTest/sent_priority
ok 17 /engine/Geary.ContactHarvesterImplTest/received_priority
# End of Geary.ContactHarvesterImplTest tests
# Start of Geary.EngineTest tests
ok 18 /engine/Geary.EngineTest/add_account
ok 19 /engine/Geary.EngineTest/remove_account
ok 20 /engine/Geary.EngineTest/re_add_account
# End of Geary.EngineTest tests
# Start of Geary.FolderPathTest tests
ok 21 /engine/Geary.FolderPathTest/get_child_from_root
ok 22 /engine/Geary.FolderPathTest/get_child_from_child
ok 23 /engine/Geary.FolderPathTest/root_is_root
ok 24 /engine/Geary.FolderPathTest/child_is_not_root
ok 25 /engine/Geary.FolderPathTest/as_array
ok 26 /engine/Geary.FolderPathTest/is_top_level
ok 27 /engine/Geary.FolderPathTest/distinct_roots_compare
ok 28 /engine/Geary.FolderPathTest/path_to_string
ok 29 /engine/Geary.FolderPathTest/path_parent
ok 30 /engine/Geary.FolderPathTest/path_equal
ok 31 /engine/Geary.FolderPathTest/path_hash
ok 32 /engine/Geary.FolderPathTest/path_compare
ok 33 /engine/Geary.FolderPathTest/path_compare_normalised
ok 34 /engine/Geary.FolderPathTest/root_instances_compare
ok 35 /engine/Geary.FolderPathTest/variant_representation
# End of Geary.FolderPathTest tests
# Start of Geary.IdleManagerTest tests
ok 36 /engine/Geary.IdleManagerTest/weak_ref
ok 37 /engine/Geary.IdleManagerTest/start_reset
ok 38 /engine/Geary.IdleManagerTest/test_run
# End of Geary.IdleManagerTest tests
# Start of Geary.TimeoutManagerTest tests
3/5 org.gnome.Geary.appdata.xml-validate    OK       0.04 s
ok 39 /engine/Geary.TimeoutManagerTest/weak_ref
ok 40 /engine/Geary.TimeoutManagerTest/start_reset
# End of Geary.TimeoutManagerTest tests
# Start of Geary.TlsNegotiationMethodTest tests
ok 41 /engine/Geary.TlsNegotiationMethodTest/to_value
ok 42 /engine/Geary.TlsNegotiationMethodTest/for_value
# End of Geary.TlsNegotiationMethodTest tests
# Start of Geary.App.ConversationTest tests
ok 43 /engine/Geary.App.ConversationTest/add_basic
ok 44 /engine/Geary.App.ConversationTest/add_duplicate
ok 45 /engine/Geary.App.ConversationTest/add_multipath
ok 46 /engine/Geary.App.ConversationTest/remove_basic
ok 47 /engine/Geary.App.ConversationTest/remove_nonexistent
ok 48 /engine/Geary.App.ConversationTest/get_emails
ok 49 /engine/Geary.App.ConversationTest/get_emails_by_location
ok 50 /engine/Geary.App.ConversationTest/get_emails_blacklist
ok 51 /engine/Geary.App.ConversationTest/get_emails_marked_for_deletion
ok 52 /engine/Geary.App.ConversationTest/count_email_in_folder
# End of Geary.App.ConversationTest tests
# Start of Geary.App.ConversationSetTest tests
ok 53 /engine/Geary.App.ConversationSetTest/add_all_basic
ok 54 /engine/Geary.App.ConversationSetTest/add_all_duplicate
ok 55 /engine/Geary.App.ConversationSetTest/add_all_append_descendants
ok 56 /engine/Geary.App.ConversationSetTest/add_all_append_ancestors
ok 57 /engine/Geary.App.ConversationSetTest/add_all_merge
ok 58 /engine/Geary.App.ConversationSetTest/add_all_multi_path
ok 59 /engine/Geary.App.ConversationSetTest/add_all_append_path
ok 60 /engine/Geary.App.ConversationSetTest/remove_all_removed
ok 61 /engine/Geary.App.ConversationSetTest/remove_all_trimmed
ok 62 /engine/Geary.App.ConversationSetTest/remove_all_remove_path
ok 63 /engine/Geary.App.ConversationSetTest/remove_all_base_folder
# End of Geary.App.ConversationSetTest tests
# Start of Geary.App.ConversationMonitorTest tests
# GLib-GIO-DEBUG: Failed to initialize portal (GNetworkMonitorPortal) for gio-network-monitor: Not using portals
# GLib-GIO-DEBUG: Failed to initialize networkmanager (GNetworkMonitorNM) for gio-network-monitor: Could not connect: No such file or directory
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation netlink (GNetworkMonitorNetlink) for ‘gio-network-monitor’
ok 64 /engine/Geary.App.ConversationMonitorTest/start_stop_monitoring
ok 65 /engine/Geary.App.ConversationMonitorTest/open_error
ok 66 /engine/Geary.App.ConversationMonitorTest/load_single_message
ok 67 /engine/Geary.App.ConversationMonitorTest/load_multiple_messages
ok 68 /engine/Geary.App.ConversationMonitorTest/load_related_message
ok 69 /engine/Geary.App.ConversationMonitorTest/base_folder_message_appended
ok 70 /engine/Geary.App.ConversationMonitorTest/base_folder_message_removed
# random seed: R02Sc844d02b40e6d92ffecb59c6afabbb6d
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation memory (GMemorySettingsBackend) for ‘gsettings-backend’
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
1..62
# Start of client tests
# Start of AccountManagerTest tests
ok 1 /client/AccountManagerTest/create_account
ok 2 /client/AccountManagerTest/create_orphan_account
ok 3 /client/AccountManagerTest/create_orphan_account_with_legacy
ok 4 /client/AccountManagerTest/create_orphan_account_with_existing_dirs
ok 5 /client/AccountManagerTest/account_config_v1
ok 6 /client/AccountManagerTest/account_config_legacy
ok 7 /client/AccountManagerTest/service_config_v1
ok 8 /client/AccountManagerTest/service_config_legacy
# End of AccountManagerTest tests
# Start of ClientWebViewTest tests
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
ok 9 /client/ClientWebViewTest/init_web_context
ok 10 /client/ClientWebViewTest/load_resources
# End of ClientWebViewTest tests
# Start of ComposerWebViewTest tests
ok 11 /client/ComposerWebViewTest/load_resources
ok 12 /client/ComposerWebViewTest/edit_context
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 71 /engine/Geary.App.ConversationMonitorTest/external_folder_message_appended
ok 72 /engine/Geary.App.ConversationMonitorTest/conversation_marked_as_deleted
# End of Geary.App.ConversationMonitorTest tests
# Start of Geary.Ascii.Test tests
ok 73 /engine/Geary.Ascii.Test/index_of
ok 74 /engine/Geary.Ascii.Test/last_index_of
# End of Geary.Ascii.Test tests
# Start of Geary.ConfigFileTest tests
ok 75 /engine/Geary.ConfigFileTest/test_string
ok 76 /engine/Geary.ConfigFileTest/test_string_fallback
ok 77 /engine/Geary.ConfigFileTest/test_string_list
ok 78 /engine/Geary.ConfigFileTest/test_string_list
ok 79 /engine/Geary.ConfigFileTest/test_bool
ok 80 /engine/Geary.ConfigFileTest/test_int
ok 81 /engine/Geary.ConfigFileTest/test_uint16
ok 82 /engine/Geary.ConfigFileTest/test_has_key
ok 83 /engine/Geary.ConfigFileTest/test_key_remove
ok 84 /engine/Geary.ConfigFileTest/test_group_exists
ok 85 /engine/Geary.ConfigFileTest/test_group_remove
# End of Geary.ConfigFileTest tests
# Start of Geary.Db.DatabaseTest tests
ok 86 /engine/Geary.Db.DatabaseTest/transient_open
ok 87 /engine/Geary.Db.DatabaseTest/open_existing
ok 88 /engine/Geary.Db.DatabaseTest/open_create_file
ok 89 /engine/Geary.Db.DatabaseTest/open_create_dir
ok 90 /engine/Geary.Db.DatabaseTest/open_create_dir_existing
ok 91 /engine/Geary.Db.DatabaseTest/open_check_corruption
ok 92 /engine/Geary.Db.DatabaseTest/open_create_check
# End of Geary.Db.DatabaseTest tests
# Start of Geary.Db.VersionedDatabaseTest tests
ok 93 /engine/Geary.Db.VersionedDatabaseTest/open_new
# End of Geary.Db.VersionedDatabaseTest tests
# Start of Geary.HTML.Util tests
ok 94 /engine/Geary.HTML.Util/preserve_whitespace
ok 95 /engine/Geary.HTML.Util/smart_escape_div
ok 96 /engine/Geary.HTML.Util/smart_escape_no_closing_tag
ok 97 /engine/Geary.HTML.Util/smart_escape_img
ok 98 /engine/Geary.HTML.Util/smart_escape_xhtml_img
ok 99 /engine/Geary.HTML.Util/smart_escape_mixed
ok 100 /engine/Geary.HTML.Util/smart_escape_text
ok 101 /engine/Geary.HTML.Util/smart_escape_text_url
ok 102 /engine/Geary.HTML.Util/remove_html_tags
# End of Geary.HTML.Util tests
# Start of Geary.Imap.DataFormatTest tests
ok 103 /engine/Geary.Imap.DataFormatTest/is_atom_special
# End of Geary.Imap.DataFormatTest tests
# Start of Geary.Imap.CreateCommandTest tests
ok 104 /engine/Geary.Imap.CreateCommandTest/basic_create
ok 105 /engine/Geary.Imap.CreateCommandTest/special_use
# End of Geary.Imap.CreateCommandTest tests
# Start of Geary.Imap.DeserializerTest tests
ok 106 /engine/Geary.Imap.DeserializerTest/parse_unquoted
ok 107 /engine/Geary.Imap.DeserializerTest/parse_quoted
ok 108 /engine/Geary.Imap.DeserializerTest/parse_number
ok 109 /engine/Geary.Imap.DeserializerTest/parse_list
ok 110 /engine/Geary.Imap.DeserializerTest/parse_response_code
ok 111 /engine/Geary.Imap.DeserializerTest/parse_bad_list
ok 112 /engine/Geary.Imap.DeserializerTest/parse_bad_code
ok 113 /engine/Geary.Imap.DeserializerTest/gmail_greeting
ok 114 /engine/Geary.Imap.DeserializerTest/cyrus_2_4_greeting
ok 115 /engine/Geary.Imap.DeserializerTest/aliyun_greeting
ok 116 /engine/Geary.Imap.DeserializerTest/invalid_atom_prefix
ok 117 /engine/Geary.Imap.DeserializerTest/gmail_flags
ok 118 /engine/Geary.Imap.DeserializerTest/gmail_permanent_flags
ok 119 /engine/Geary.Imap.DeserializerTest/cyrus_flags
ok 120 /engine/Geary.Imap.DeserializerTest/runin_special_flag
ok 121 /engine/Geary.Imap.DeserializerTest/invalid_flag_prefix
ok 122 /engine/Geary.Imap.DeserializerTest/instant_eos
ok 123 /engine/Geary.Imap.DeserializerTest/bye_eos
# End of Geary.Imap.DeserializerTest tests
# Start of Geary.Imap.FetchCommandTest tests
ok 124 /engine/Geary.Imap.FetchCommandTest/list_ctor_single_data_item
ok 125 /engine/Geary.Imap.FetchCommandTest/list_ctor_single_body_item
ok 126 /engine/Geary.Imap.FetchCommandTest/list_ctor_multiple_data_item
ok 127 /engine/Geary.Imap.FetchCommandTest/list_ctor_multiple_body_item
ok 128 /engine/Geary.Imap.FetchCommandTest/list_ctor_both
# End of Geary.Imap.FetchCommandTest tests
# Start of Geary.Imap.ListParameterTest tests
ok 129 /engine/Geary.Imap.ListParameterTest/add_to_multiple_parents
# End of Geary.Imap.ListParameterTest tests
# Start of Geary.Imap.MailboxSpecifierTest tests
ok 130 /engine/Geary.Imap.MailboxSpecifierTest/to_parameter
ok 131 /engine/Geary.Imap.MailboxSpecifierTest/from_parameter
ok 132 /engine/Geary.Imap.MailboxSpecifierTest/from_folder_path
ok 133 /engine/Geary.Imap.MailboxSpecifierTest/folder_path_is_inbox
# End of Geary.Imap.MailboxSpecifierTest tests
# Start of Geary.Imap.NamespaceResponseTest tests
ok 134 /engine/Geary.Imap.NamespaceResponseTest/minimal
ok 135 /engine/Geary.Imap.NamespaceResponseTest/complete
ok 136 /engine/Geary.Imap.NamespaceResponseTest/cyrus
ok 137 /engine/Geary.Imap.NamespaceResponseTest/anonymous
# End of Geary.Imap.NamespaceResponseTest tests
# Start of Geary.ImapDB.AccountTest tests
ok 13 /client/ComposerWebViewTest/get_html
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 138 /engine/Geary.ImapDB.AccountTest/create_base_folder
ok 139 /engine/Geary.ImapDB.AccountTest/create_child_folder
ok 140 /engine/Geary.ImapDB.AccountTest/list_folders
ok 14 /client/ComposerWebViewTest/get_text
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 141 /engine/Geary.ImapDB.AccountTest/delete_folder
ok 142 /engine/Geary.ImapDB.AccountTest/delete_folder_with_child
ok 143 /engine/Geary.ImapDB.AccountTest/delete_nonexistent_folder
ok 15 /client/ComposerWebViewTest/get_text_with_quote
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 144 /engine/Geary.ImapDB.AccountTest/fetch_base_folder
ok 145 /engine/Geary.ImapDB.AccountTest/fetch_child_folder
ok 146 /engine/Geary.ImapDB.AccountTest/fetch_nonexistent_folder
# End of Geary.ImapDB.AccountTest tests
# Start of Geary.ImapDB.AttachmentTest tests
ok 147 /engine/Geary.ImapDB.AttachmentTest/new_from_minimal_mime_part
ok 148 /engine/Geary.ImapDB.AttachmentTest/new_from_complete_mime_part
ok 149 /engine/Geary.ImapDB.AttachmentTest/new_from_inline_mime_part
# End of Geary.ImapDB.AttachmentTest tests
# Start of Geary.ImapDB.AttachmentIoTest tests
ok 150 /engine/Geary.ImapDB.AttachmentIoTest/save_minimal_attachment
ok 151 /engine/Geary.ImapDB.AttachmentIoTest/save_complete_attachment
ok 152 /engine/Geary.ImapDB.AttachmentIoTest/save_qp_attachment
ok 153 /engine/Geary.ImapDB.AttachmentIoTest/list_attachments
ok 154 /engine/Geary.ImapDB.AttachmentIoTest/delete_attachments
# End of Geary.ImapDB.AttachmentIoTest tests
# Start of Geary.ImapDb.DatabaseTest tests
ok 16 /client/ComposerWebViewTest/get_text_with_nested_quote
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 155 /engine/Geary.ImapDb.DatabaseTest/open_new
# GLib-DEBUG: posix_spawn avoided (fd close requested) (child_setup specified)
ok 156 /engine/Geary.ImapDb.DatabaseTest/upgrade_0_6
geary-Message: 10:04:14.223: imap-db-database.vala:122: Garbage collection of IMAP database /build/geary-imap-db-database-test-MRLUB0/geary-0.6-db/geary.db failed: Operation was cancelled
ok 17 /client/ComposerWebViewTest/get_text_with_long_line
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 157 /engine/Geary.ImapDb.DatabaseTest/utf8_case_insensitive_collation
# End of Geary.ImapDb.DatabaseTest tests
# Start of Geary.ImapDB.EmailIdentifierTest tests
ok 158 /engine/Geary.ImapDB.EmailIdentifierTest/variant_representation
# End of Geary.ImapDB.EmailIdentifierTest tests
# Start of Geary.ImapDB.FolderTest tests
ok 159 /engine/Geary.ImapDB.FolderTest/create_read_email
ok 160 /engine/Geary.ImapDB.FolderTest/create_unread_email
ok 18 /client/ComposerWebViewTest/get_text_with_long_quote
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 161 /engine/Geary.ImapDB.FolderTest/create_no_unread_update
ok 162 /engine/Geary.ImapDB.FolderTest/merge_email
ok 19 /client/ComposerWebViewTest/get_text_with_nbsp
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 163 /engine/Geary.ImapDB.FolderTest/merge_add_flags
ok 164 /engine/Geary.ImapDB.FolderTest/merge_remove_flags
ok 165 /engine/Geary.ImapDB.FolderTest/set_flags
ok 20 /client/ComposerWebViewTest/get_text_with_named_link
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 166 /engine/Geary.ImapDB.FolderTest/set_flags_on_deleted
# End of Geary.ImapDB.FolderTest tests
# Start of Geary.ImapEngine.AccountProcessorTest tests
Test op/ok 167 /engine/Geary.ImapEngine.AccountProcessorTest/success
Test op/ok 168 /engine/Geary.ImapEngine.AccountProcessorTest/failure
ok 169 /engine/Geary.ImapEngine.AccountProcessorTest/duplicate
Test op/ok 170 /engine/Geary.ImapEngine.AccountProcessorTest/stop
# End of Geary.ImapEngine.AccountProcessorTest tests
# Start of Geary.ContactStoreImplTest tests
ok 171 /engine/Geary.ContactStoreImplTest/get_by_rfc822
ok 172 /engine/Geary.ContactStoreImplTest/search_no_match
ok 21 /client/ComposerWebViewTest/get_text_with_url_link
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 173 /engine/Geary.ContactStoreImplTest/search_email_match
ok 174 /engine/Geary.ContactStoreImplTest/search_name_match
ok 175 /engine/Geary.ContactStoreImplTest/search_utf8_latin_names
ok 22 /client/ComposerWebViewTest/get_text_with_surrounding_nbsps
# GLib-DEBUG: posix_spawn avoided (child_setup specified)
ok 176 /engine/Geary.ContactStoreImplTest/search_utf8_multi_byte_names
ok 177 /engine/Geary.ContactStoreImplTest/update_new_contact
ok 23 /client/ComposerWebViewTest/update_signature
# End of ComposerWebViewTest tests
# Start of ConfigurationTest tests
ok 24 /client/ConfigurationTest/desktop_environment
# End of ConfigurationTest tests
# Start of GearyApplicationTest tests
/nix/store/g4bm5j2s9bqknqbf2kmqg6gwf93d3bhg-geary-3.34.1/bin/geary: 3.34.1
ok 25 /client/GearyApplicationTest/paths_when_installed
# End of GearyApplicationTest tests
# Start of UtilAvatarTest tests
ok 26 /client/UtilAvatarTest/extract_initials
# End of UtilAvatarTest tests
# Start of UtilCacheTest tests
Expected true
**
geary:ERROR:test/9f86d08@@test-lib@sta/test-case.c:584:assert_true: code should not be reached
Bail out! geary:ERROR:test/9f86d08@@test-lib@sta/test-case.c:584:assert_true: code should not be reached
ok 178 /engine/Geary.ContactStoreImplTest/update_existing_contact
# End of Geary.ContactStoreImplTest tests
# Start of Geary.Inet.Test tests
ok 179 /engine/Geary.Inet.Test/is_valid_display_host_dns
ok 180 /engine/Geary.Inet.Test/is_valid_display_host_ipv4
ok 181 /engine/Geary.Inet.Test/is_valid_display_host_ipv6
# End of Geary.Inet.Test tests
# Start of Geary.Mime.ContentTypeTest tests
ok 182 /engine/Geary.Mime.ContentTypeTest/static_defaults
ok 183 /engine/Geary.Mime.ContentTypeTest/get_file_name_extension
ok 184 /engine/Geary.Mime.ContentTypeTest/guess_type_from_name
ok 185 /engine/Geary.Mime.ContentTypeTest/guess_type_from_buf
# End of Geary.Mime.ContentTypeTest tests
# Start of Geary.Outbox.EmailIdentifierTest tests
ok 186 /engine/Geary.Outbox.EmailIdentifierTest/variant_representation
# End of Geary.Outbox.EmailIdentifierTest tests
# Start of Geary.RFC822.MailboxAddressTest tests
ok 187 /engine/Geary.RFC822.MailboxAddressTest/is_valid_address
ok 188 /engine/Geary.RFC822.MailboxAddressTest/unescaped_constructor
ok 189 /engine/Geary.RFC822.MailboxAddressTest/from_rfc822_string_encoded
ok 190 /engine/Geary.RFC822.MailboxAddressTest/has_distinct_name
ok 191 /engine/Geary.RFC822.MailboxAddressTest/is_spoofed
ok 192 /engine/Geary.RFC822.MailboxAddressTest/to_full_display
ok 193 /engine/Geary.RFC822.MailboxAddressTest/to_short_display
ok 194 /engine/Geary.RFC822.MailboxAddressTest/to_rfc822_address
ok 195 /engine/Geary.RFC822.MailboxAddressTest/to_rfc822_string
ok 196 /engine/Geary.RFC822.MailboxAddressTest/equal_to
# End of Geary.RFC822.MailboxAddressTest tests
# Start of Geary.RFC822.MailboxAddressesTest tests
ok 197 /engine/Geary.RFC822.MailboxAddressesTest/from_rfc822_string_encoded
ok 198 /engine/Geary.RFC822.MailboxAddressesTest/from_rfc822_string_quoted
ok 199 /engine/Geary.RFC822.MailboxAddressesTest/to_rfc822_string
# End of Geary.RFC822.MailboxAddressesTest tests
# Start of Geary.RFC822.MessageTest tests
ok 200 /engine/Geary.RFC822.MessageTest/basic_message_from_buffer
ok 201 /engine/Geary.RFC822.MessageTest/encoded_recipient
ok 202 /engine/Geary.RFC822.MessageTest/duplicate_mailbox
ok 203 /engine/Geary.RFC822.MessageTest/duplicate_message_id
ok 204 /engine/Geary.RFC822.MessageTest/text_plain_as_plain
ok 205 /engine/Geary.RFC822.MessageTest/text_plain_as_html
ok 206 /engine/Geary.RFC822.MessageTest/text_html_as_html
ok 207 /engine/Geary.RFC822.MessageTest/text_html_as_plain
ok 208 /engine/Geary.RFC822.MessageTest/tnef_extract_attachments
ok 209 /engine/Geary.RFC822.MessageTest/multipart_alternative_as_plain
ok 210 /engine/Geary.RFC822.MessageTest/multipart_alternative_as_converted_html
ok 211 /engine/Geary.RFC822.MessageTest/multipart_alternative_as_html
ok 212 /engine/Geary.RFC822.MessageTest/get_preview
# End of Geary.RFC822.MessageTest tests
# Start of Geary.RFC822.MessageDataTest tests
ok 213 /engine/Geary.RFC822.MessageDataTest/date_from_rfc822
ok 214 /engine/Geary.RFC822.MessageDataTest/date_to_rfc822
ok 215 /engine/Geary.RFC822.MessageDataTest/PreviewText.with_header
# End of Geary.RFC822.MessageDataTest tests
# Start of Geary.RFC822.PartTest tests
ok 216 /engine/Geary.RFC822.PartTest/new_from_minimal_mime_part
ok 217 /engine/Geary.RFC822.PartTest/new_from_complete_mime_part
ok 218 /engine/Geary.RFC822.PartTest/write_to_buffer_plain
ok 219 /engine/Geary.RFC822.PartTest/write_to_buffer_plain_crlf
ok 220 /engine/Geary.RFC822.PartTest/write_to_buffer_plain_ical
ok 221 /engine/Geary.RFC822.PartTest/write_to_buffer_plain_utf8
# End of Geary.RFC822.PartTest tests
# Start of Geary.RFC822.Utils.Test tests
ok 222 /engine/Geary.RFC822.Utils.Test/to_preview_text
# End of Geary.RFC822.Utils.Test tests
# Start of Geary.String.Test tests
ok 223 /engine/Geary.String.Test/test_whitespace
ok 224 /engine/Geary.String.Test/test_nonprinting
ok 225 /engine/Geary.String.Test/test_contains_any_char
# End of Geary.String.Test tests
# End of engine tests
4/5 engine-tests                            OK       5.78 s
5/5 client-tests                            FAIL     6.13 s (killed by signal 6 SIGABRT)

Ok:                    4
Expected Fail:         0
Fail:                  1
Unexpected Pass:       0
Skipped:               0
Timeout:               0

builder for '/nix/store/xxk5gb8qin2mfhwvlzcdk00b0q995jnz-geary-3.34.1.drv' failed with exit code 1

```
